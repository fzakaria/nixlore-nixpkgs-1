From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Sun, 30 Mar 2025 13:45:13 +0000
Message-ID: <392837.rc2020162171@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2020162171
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,169 @@
> [...]
> +      ]
> +      ++ lib.optionals cfg.xwayland.enable [
> +        xwayland
> +      ]
> +      ++ lib.optionals config.services.flatpak.enable [
> +        cosmic-store
> +      ]
> +    ) config.environment.cosmic.excludePackages;

Should we allow "any" (including core ones) cosmic package to be excluded? For example Cinnamon and LQXT both only lets you exclude optional packages.

https://github.com/NixOS/nixpkgs/blob/f1e64b53b2ebe304cdb4cd24bdcbeb9607da552a/nixos/modules/services/x11/desktop-managers/cinnamon.nix#L181-L196

https://github.com/NixOS/nixpkgs/blob/f1e64b53b2ebe304cdb4cd24bdcbeb9607da552a/nixos/modules/services/x11/desktop-managers/lxqt.nix#L58-L60
