From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Tue, 01 Apr 2025 18:21:15 +0000
Message-ID: <392837.rc2023467256@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2023467256
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,142 @@
> [...]
> +    programs.dconf.packages = [ pkgs.cosmic-session ];
> +    security.polkit.enable = true;
> +    security.rtkit.enable = true;
> +    services.accounts-daemon.enable = true;
> +    services.displayManager.sessionPackages = [ pkgs.cosmic-session ];
> +    services.libinput.enable = true;
> +    services.upower.enable = true;
> +    # Setup PAM authentication for the `cosmic-greeter` user

This comment is incorrect. This has nothing to do with the `cosmic-greeter` user and is for screenlocking, as the original comment stated (idk why this comment was changed when this was copied)
