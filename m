From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Wed, 30 Apr 2025 19:25:54 +0000
Message-ID: <401159.rc2069315203@nixpkgs.nixlore.dev>
In-Reply-To: <401159.rc2067402849@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev> <401159.rc2067402849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#discussion_r2069315203
X-GitHub-Login: HeitorAugustoLN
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

> I determined this list by running all existing `nixosTests.cosmic*` tests by removing one package at a time. When even one test failed, I added said removed package to the `corePkgs` list.

It probably fails because the test launches `cosmic-settings` and also launches an applet. But it is not required by the session, as you can see in: [pop-os/cosmic-session @ src/main.rs](https://github.com/pop-os/cosmic-session/blob/80209d5aadcfc05803eaa5b5099a5db1550d3fb1/src/main.rs), unlike the rest of the packages.

> About moving the `xwayland` package outside this list, please read the comment justifying it's inclusion. The `xwayland` package can be included or excluded using the `services.desktopManager.cosmic.xwayland.enable` option. It doesn't make sense if `services.desktopManager.cosmic.xwayland.enable` is enabled but the user is removing the `xwayland` package; given that the only thing that the `services.desktopManager.cosmic.xwayland.enable` option does is add or not add the `xwayland` package to `environment.systemPackages`.

I didn't mean to make xwayland excludable, I just think we can move it to outside the variable, to make the code cleaner
