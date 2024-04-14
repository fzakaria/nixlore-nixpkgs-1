From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Sun, 14 Apr 2024 21:07:49 +0000
Message-ID: <297434.c2054184757@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2054184757
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, I've tested this again and now it's working without xserver enabled. Thanks!
However, I have a few warnings when rebuilding my system with it:
```
trace: Obsolete option `services.xserver.displayManager.autoLogin' is used. It was renamed to `services.displayManager.autoLogin'.
trace: Obsolete option `services.xserver.displayManager.sessionData' is used. It was renamed to `services.displayManager.sessionData'.
```
Additionally, `nix-tree` tells me that `xorg-server` and `xauth` are still installed on my system by `ly-data-wrapper`, even if `services.xserver.enable = false;`. I think it would be good to omit those from ly's config when xserver isn't enabled, thus limiting the amount of installed packages.

Lastly, I've found that ly isn't starting Hyprland correctly, while the same wayland-session file works fine when started from sddm. But that probably isn't caused by this PR but rather by ly itself.
