From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Wed, 30 Apr 2025 14:02:37 +0000
Message-ID: <401159.rc2068735313@nixpkgs.nixlore.dev>
In-Reply-To: <401159.rc2067402849@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev> <401159.rc2067402849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#discussion_r2068735313
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -7,11 +7,39 @@
> [...]
> +      cosmic-workspaces-epoch
> +    ]
> +    ++ lib.optionals cfg.xwayland.enable [
> +      # Why would you want to enable XWayland but exclude the package
> +      # providing XWayland support? Doesn't make sense. Add `xwayland` to the
> +      # `corePkgs` list.
> +      xwayland
> +    ];

I determined this list by running all existing `nixosTests.cosmic*` tests by removing one package at a time. When even one test failed, I added said removed package to the `corePkgs` list.

About moving the `xwayland` package outside this list, please read the comment justifying it's inclusion. The `xwayland` package can be included or excluded using the `services.desktopManager.cosmic.xwayland.enable` option. It doesn't make sense if `services.desktopManager.cosmic.xwayland.enable` is enabled but the user is removing the `xwayland` package; given that the only thing that the `services.desktopManager.cosmic.xwayland.enable` option does is add or not add the `xwayland` package to `environment.systemPackages`.
