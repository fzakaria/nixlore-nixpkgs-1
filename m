From: "OsiPog" <OsiPog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module option request: configuring weston for SDDM
Date: Mon, 01 Jul 2024 13:49:29 +0000
Message-ID: <317253.c2200212277@nixpkgs.nixlore.dev>
In-Reply-To: <317253@nixpkgs.nixlore.dev>
References: <317253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317253#issuecomment-2200212277
X-GitHub-Login: OsiPog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider a monitor setup where one monitor is manually rotated to portrait orientation. Usually monitors don't come with built-in settings for rotation of the displayed screen, so the software must make that adjustment.
I wouldn't consider that a "hack" as it's just a customization of the weston monitor setup. 

When using some XDisplay compositor it's recommended to just use the `DisplayCommand=` setting in the `/etc/ssd.conf` pointing to a script that executes some `xrandr` commands. The problem is that when the compositor is using wayland that script isn't called. 

So the idea is to modify the `weston.ini` config itself.
