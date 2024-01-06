From: "Ellipse0934" <Ellipse0934@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option Request: hardware.trackpoint.disablePointer
Date: Sat, 06 Jan 2024 15:07:13 +0000
Message-ID: <279176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279176
X-GitHub-Login: Ellipse0934
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Add an option `hardware.trackpoint.disablePointer` to disable the pointer (not affecting the button state).

### Background

On my ThinkPad X280 the trackpoint is malfunctional. I generally disable it but since the two physical mouse buttons also get disabled with it so I intentionally only disable the pointer part. This may be a useful feature for people in the same or similar situation.

TrackPoint is the red circle in ThinkPad keyboards  b/w G,H & B keys which acts as a mouse.

### Technical Details

I have done this. One way is to set `xserver.libinput.enable = true; xserver.xserver.libinput.mouse.transformationMatrix = "0 0 0 0 0 0 0 0 1";`.
But a generalized solution will probably involve looking at the driver being used and then setting this. May require some additional investigation to have this implemented cleanly. Happy to work on this in my free time but a thumbs up or comments will be helpful.

Also, as a sidenote the `hardware.trackpoint.enable` currently means "Enable sensitivity and speed configuration for trackpoints" which looks inaccurate to me but I don't know if anything can be done about it. Ideally it should just switch the trackpoint on/off.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279176
