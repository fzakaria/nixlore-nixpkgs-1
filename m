From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm-status: use structured RFC42 style settings
Date: Sat, 14 Jun 2025 04:48:55 +0000
Message-ID: <416212.rc2146439788@nixpkgs.nixlore.dev>
In-Reply-To: <416212.rc2143365843@nixpkgs.nixlore.dev>
References: <416212@nixpkgs.nixlore.dev> <416212.rc2143365843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416212#discussion_r2146439788
X-GitHub-Login: gepbird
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

> I mean, if there any use for it other than enabling upower when needed? 

From Nix's side, it's only used for conditionally enabling upower. For users this is a major configuration which is likely to be always defined when using `dwm-status`, I think it deserves to be an option at `settings.order`
