// ------------------
// Movement
// ------------------

ysp += 0.2;

xsp = 0;

if (keyboard_check(vk_left))
{
    xsp = -5;
}

if (keyboard_check(vk_right))
{
    xsp = 5;
}

if (place_meeting(x, y + 1, OurPlatform))
{
    ysp = 0;

    if (keyboard_check(vk_up))
    {
        ysp = -5;
    }
}

move_and_collide(xsp, ysp, OurPlatform);

// ------------------
// Flag
// ------------------

if (place_meeting(x, y, OurFlag))
{
    room_goto_next();
}

// ------------------
// Activate Checkpoint
// ------------------

var cp = instance_place(x, y, OurCheckpoint);

if (cp != noone)
{
    if (cp.id != global.active_checkpoint_id)
    {
        global.checkpoint_x = cp.x;
        global.checkpoint_y = cp.y;
        global.active_checkpoint_id = cp.id;

        cp.image_index = 1;
    }
}

// ------------------
// Death by Spikes
// ------------------

if (place_meeting(x, y, OurSpikes))
{
    if (global.active_checkpoint_id != noone)
    {
        x = global.checkpoint_x;
        y = global.checkpoint_y - 5;

        xsp = 0;
        ysp = 0;

        exit; // CRITICAL
    }
    else
    {
        room_restart();
    }
}

if (place_meeting(x, y, OurFinalFlag))
{
    // Reset checkpoint so player starts fresh
    global.active_checkpoint_id = noone;

    // Go back to Room 1
    room_goto(Room1);
}
