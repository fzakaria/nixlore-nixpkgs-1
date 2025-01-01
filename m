From: "mrmagic223325" <mrmagic223325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender 4.3.2 crashes under certain conditions
Date: Wed, 01 Jan 2025 13:37:29 +0000
Message-ID: <369850.c2567013154@nixpkgs.nixlore.dev>
In-Reply-To: <369850@nixpkgs.nixlore.dev>
References: <369850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369850#issuecomment-2567013154
X-GitHub-Login: mrmagic223325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cannot replicate. I tried, running Blender via Wayland on Sway: export default cube to obj, then import it, this was successful and everything seems normal.

I also tried importing the default cube as an OBJ and this does crash for me.

> You may wish to triage by using a simple OBJ as above, by running Blender via X11, and trying a different Wayland compositor.

I tried using Blender installed through Steam and that version does not have any problems loading OBJ files on my system.

I also tried running the NixOS package under XWayland by unsetting the `WAYLAND_DISPLAY` variable and this resolved the issue.

I Further tried running 4.3.2 downloaded directly from blender.org in an FHS environment under both X11 and Wayland and the issue did not occur.

It seems to be a problem specifically with the NixOS package + Wayland.
