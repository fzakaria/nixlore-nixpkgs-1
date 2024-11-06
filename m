From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg crashes at startup, starting graphical session impossible
Date: Wed, 06 Nov 2024 16:44:07 +0000
Message-ID: <352328.c2460277680@nixpkgs.nixlore.dev>
In-Reply-To: <352328@nixpkgs.nixlore.dev>
References: <352328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352328#issuecomment-2460277680
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the problem does go away when I comment out `hardware.graphics.extraPackages = [ pkgs.mesa.drivers ];`, apparently I actually hadn't  tried that. But, this means no Mesa support, which means e.g. I can't run blender (See [Blender segfaults on start · Issue #75868 · NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/issues/75868) 
(adding mesa, as suggested in [this comment there](https://github.com/NixOS/nixpkgs/issues/75868#issuecomment-1233615308) had previously fixed that issue for me)

Examing the coredump log led me to this Archlinux Subreddit thread: [Xorg segfault with xinit : r/archlinux](https://www.reddit.com/r/archlinux/comments/18vciqr/xorg_segfault_with_xinit/). I have Intel HD Graphics 4000, which according to [this answer](https://askubuntu.com/a/1451436/1944791) should be supported by the crocus driver.

My question is: It seems that somehow the option `    Option      "DRI"  "crocus"` would need to be configured, but `/etc/X11/xorg.conf.d/20-intel.conf` seems to be ignored under nixos, is there some package option where it can be added? 


I tried adding it in `services.xserver.deviceSection` in my `configuration.nix`, but it didn't do anything there either.
