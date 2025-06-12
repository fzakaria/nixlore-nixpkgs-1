From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm-status: use structured RFC42 style settings
Date: Thu, 12 Jun 2025 18:16:54 +0000
Message-ID: <416212.rc2143365843@nixpkgs.nixlore.dev>
In-Reply-To: <416212.patch.daf30d2fcd01@nixpkgs.nixlore.dev>
References: <416212@nixpkgs.nixlore.dev> <416212.patch.daf30d2fcd01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416212#discussion_r2143365843
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dwm-status.nix b/nixos/modules/services/misc/dwm-status.nix
> @@ -30,27 +26,12 @@ in
> [...]
> -            "network"
> -            "time"
> -          ]
> -        );
> -        description = ''
> -          List of enabled features in order.
> -        '';
> -      };

About `cfg.order`, I have two thoughts:
- not to make it an option
- make it an option, but under `cfg.settings` (see the first codeblock in the linked RFC how it's done)

I mean, if there any use for it other than enabling upower when needed? With `pkgs.formats`-based `cfg.settings`, it's possible to access it anyway (and the `or []` failsafe, in case the user didn't specify the order).
