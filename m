From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Mon, 15 Apr 2024 12:54:30 +0000
Message-ID: <297434.c2056786935@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2056786935
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> trace: Obsolete option `services.xserver.displayManager.autoLogin' is used. It was renamed to `services.displayManager.autoLogin'.
> trace: Obsolete option `services.xserver.displayManager.sessionData' is used. It was renamed to `services.displayManager.sessionData'.

Sorry, I forget to rename some configs. It has been updated in the new commit.

> Additionally, nix-tree tells me that xorg-server and xauth are still installed on my
> system by ly-data-wrapper, even if services.xserver.enable = false;. I think it
> would be good to omit those from ly's config when xserver isn't enabled, thus limiting
> the amount of installed packages.

I add a condition check for the default data wrapper, and it should
avoid to install x11 packages if services.xserver.enable is false.

> Lastly, I've found that ly isn't starting Hyprland correctly, while the same
> wayland-session file works fine when started from sddm. But that probably isn't caused
> by this PR but rather by ly itself.

I find some relative issues in hyprland and ly. I think it caused by ly itself.
