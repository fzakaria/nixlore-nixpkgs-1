From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Tue, 29 Apr 2025 20:43:20 +0000
Message-ID: <401159.rc2067402849@nixpkgs.nixlore.dev>
In-Reply-To: <401159.patch.38edd1aa6fed@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev> <401159.patch.38edd1aa6fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#discussion_r2067402849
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

`cosmic-applets` and `cosmic-settings` are not strictly needed by the COSMIC Desktop session.
Also, we could move the xwayland package addition outside this variable.

```suggestion
  corePkgs =
    with pkgs;
    [
      cosmic-applibrary
      cosmic-bg
      cosmic-comp
      cosmic-files
      config.services.displayManager.cosmic-greeter.package
      cosmic-idle
      cosmic-launcher
      cosmic-notifications
      cosmic-osd
      cosmic-panel
      cosmic-session
      cosmic-settings-daemon
      cosmic-workspaces-epoch
    ];
```
