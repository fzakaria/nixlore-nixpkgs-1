From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify window can't be resized/interacted with
Date: Tue, 26 Dec 2023 05:17:17 +0000
Message-ID: <269790.c1869262239@nixpkgs.nixlore.dev>
In-Reply-To: <269790@nixpkgs.nixlore.dev>
References: <269790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269790#issuecomment-1869262239
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing this issue with Spotify in a GNOME Wayland session running the latest nixos-unstable. Opening from a terminal emulator works great, but using the GNOME app launcher thingy causes the issue.

To me it seems that the bounding boxes/coordinates used for rendering get scaled by the HiDPI scaling factor, but the window size does not. I have a 200% HiDPI scaling factor on a 4k screen, so the window for me is always only the upper left quarter of what it should be, showing the upper left quarter of the contents.

Interestingly enough, the bounding boxes/coordinates for clicks/hover actions/etc. seem to be scaled twice, resulting in hover/click events not matching the graphics shown. This means that to click a button at (20,20) from the to left corner, you need to click at (40,40), but if you're out of luck, the window already ends at (30, 30).

*Side note:*  I've had these issues before with a Qt app under wayland on ArchLinux (also with GNOME), though I do remember being able to click outside the visible window, with the graphics not having been scaled at all (i.e. at 1:1 device pixel to logical pixel), but the window and bounding boxes having been scaled. But that is probably not immediately relevant here.
