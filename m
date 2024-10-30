From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Wed, 30 Oct 2024 18:25:14 +0000
Message-ID: <352419.rc1823179739@nixpkgs.nixlore.dev>
In-Reply-To: <352419.rc1823071494@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev> <352419.rc1823071494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#discussion_r1823179739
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

> Just checking: `.dev` is definitely correct here?

Changed to `.out` to prevent additional propagations
```
result-dev
├── mkspecs
│   └── modules
│       ├── qt_lib_waylandclient.pri
│       ├── qt_lib_waylandclient_private.pri
│       ├── qt_lib_waylandcompositoriviapplication.pri
│       ├── qt_lib_waylandcompositoriviapplication_private.pri
│       ├── qt_lib_waylandcompositorpresentationtime.pri
│       ├── qt_lib_waylandcompositorpresentationtime_private.pri
│       ├── qt_lib_waylandcompositor.pri
│       ├── qt_lib_waylandcompositor_private.pri
│       ├── qt_lib_waylandcompositorwlshell.pri
│       ├── qt_lib_waylandcompositorwlshell_private.pri
│       ├── qt_lib_waylandcompositorxdgshell.pri
│       ├── qt_lib_waylandcompositorxdgshell_private.pri
│       ├── qt_lib_wayland_egl_client_hw_integration_private.pri
│       ├── qt_lib_wayland_egl_compositor_hw_integration_private.pri
│       ├── qt_lib_waylandglobal_private.pri
│       └── qt_lib_wl_shell_integration_private.pri
└── nix-support
    ├── propagated-build-inputs
    └── propagated-native-build-inputs
```

The `out` is a bit weird as it contains `lib/cmake`,`lib/pkgconfig`,`include`  which should be in $dev but `qtModule.nix` has `moveToDev = false`
