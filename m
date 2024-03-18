From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.nsight_systems: fix crash
Date: Mon, 18 Mar 2024 17:18:50 +0000
Message-ID: <291471.rc1528965261@nixpkgs.nixlore.dev>
In-Reply-To: <291471.rc1528857749@nixpkgs.nixlore.dev>
References: <291471@nixpkgs.nixlore.dev> <291471.rc1528857749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291471#discussion_r1528965261
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -220,27 +220,29 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
> [...]
>          "nsight-systems/*/*/libstdc*"
>          "nsight-systems/*/*/libboost*"
>          "nsight-systems/*/*/lib{ssl,ssh,crypto}*"
>          "nsight-systems/*/*/lib{arrow,jpeg}*"
>          "nsight-systems/*/*/Mesa"
>          "nsight-systems/*/*/python/bin/python"
>          "nsight-systems/*/*/libexec"
> -        "nsight-systems/*/*/Plugins"

Agreed, but the additional code I added overwrites the Qt ones with links. These are the ones which remain:

```
/nix/store/k3vnvanjxvfr0jvkf0y6ijjka7nk2km3-nsight_systems-2023.2.3.1004-bin/nsight-systems/2023.2.3/host-linux-x64/Plugins/CorePlugin/libCorePlugin.so
/nix/store/k3vnvanjxvfr0jvkf0y6ijjka7nk2km3-nsight_systems-2023.2.3.1004-bin/nsight-systems/2023.2.3/host-linux-x64/Plugins/QuadDPlugin/libQuadDPlugin.so
/nix/store/k3vnvanjxvfr0jvkf0y6ijjka7nk2km3-nsight_systems-2023.2.3.1004-bin/nsight-systems/2023.2.3/host-linux-x64/Plugins/wayland-decoration-client/libbradient.so
/nix/store/k3vnvanjxvfr0jvkf0y6ijjka7nk2km3-nsight_systems-2023.2.3.1004-bin/nsight-systems/2023.2.3/host-linux-x64/Plugins/wayland-graphics-integration-client/libshm-emulation-server.so
/nix/store/k3vnvanjxvfr0jvkf0y6ijjka7nk2km3-nsight_systems-2023.2.3.1004-bin/nsight-systems/2023.2.3/host-linux-x64/Plugins/wayland-graphics-integration-client/libvulkan-server.so
/nix/store/k3vnvanjxvfr0jvkf0y6ijjka7nk2km3-nsight_systems-2023.2.3.1004-bin/nsight-systems/2023.2.3/host-linux-x64/Plugins/wayland-shell-integration/libwl-shell-plugin.so
/nix/store/k3vnvanjxvfr0jvkf0y6ijjka7nk2km3-nsight_systems-2023.2.3.1004-bin/nsight-systems/2023.2.3/host-linux-x64/Plugins/wayland-shell-integration/libxdg-shell.so
/nix/store/k3vnvanjxvfr0jvkf0y6ijjka7nk2km3-nsight_systems-2023.2.3.1004-bin/nsight-systems/2023.2.3/host-linux-x64/Plugins/wayland-shell-integration/libivi-shell.so
/nix/store/k3vnvanjxvfr0jvkf0y6ijjka7nk2km3-nsight_systems-2023.2.3.1004-bin/nsight-systems/2023.2.3/host-linux-x64/Plugins/wayland-shell-integration/libfullscreen-shell-v1.so
```
