From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Tue, 01 Apr 2025 18:20:22 +0000
Message-ID: <392837.rc2023466213@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2023466213
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,142 @@
> [...]
> +          wants = [ "xdg-desktop-autostart.target" ];
> +          before = [ "xdg-desktop-autostart.target" ];
> +        };
> +        tray = {
> +          description = "Cosmic Tray Target";
> +          requires = [ "graphical-session-pre.target" ];
> +        };
> +      };

This is a home-manager concern and not a nixpkgs concern and has no business in the nixpkgs repository (which would have been more obvious if the comments weren't removed when copy-pasting)

As the original comment also stated, this was a temporary kludge for home-manager 24.11 which did not have <https://github.com/nix-community/home-manager/pull/6332>, so this is even extra unnecessary on unstable
