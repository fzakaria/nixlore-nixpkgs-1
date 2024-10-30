From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Wed, 30 Oct 2024 18:29:42 +0000
Message-ID: <352419.rc1823185959@nixpkgs.nixlore.dev>
In-Reply-To: <352419.rc1823071494@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev> <352419.rc1823071494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#discussion_r1823185959
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -167,10 +167,19 @@ let
> [...]
>  
>        wrapQtAppsHook = callPackage
> -        ({ makeBinaryWrapper }: makeSetupHook
> +        ({ makeBinaryWrapper, qtwayland }: makeSetupHook
>            {
>              name = "wrap-qt6-apps-hook";
>              propagatedBuildInputs = [ makeBinaryWrapper ];
> +            depsTargetTargetPropagated = lib.optionals (lib.meta.availableOn stdenv.targetPlatform qtwayland) [ qtwayland.dev ];

> I think qtbase is still necessary, so the plugins from it can be found.

Both of these launch, so I don't think it has to be propagated(at least in the wrapper itself)
```
$ env -i HOME="$HOME" DISPLAY="$DISPLAY" WAYLAND_DISPLAY="$WAYLAND_DISPLAY" XDG_RUNTIME_DIR="$XDG_RUNTIME_DIR" QT_QPA_PLATFORM=xcb PATH="$PATH" QT_PLUGIN_PATH=/nix/store/kgz360i4bwc19c35ag7m35vn7f0910k2-qtwayland-6.8.0/lib/qt-6/plugins ./result/bin/.ppic-wrapped
$ env -i HOME="$HOME" DISPLAY="$DISPLAY" WAYLAND_DISPLAY="$WAYLAND_DISPLAY" XDG_RUNTIME_DIR="$XDG_RUNTIME_DIR" QT_QPA_PLATFORM=wayland PATH="$PATH" QT_PLUGIN_PATH=/nix/store/kgz360i4bwc19c35ag7m35vn7f0910k2-qtwayland-6.8.0/lib/qt-6/plugins ./result/bin/.ppic-wrapped
```
