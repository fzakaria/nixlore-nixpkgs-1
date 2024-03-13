From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Wed, 13 Mar 2024 15:31:17 +0000
Message-ID: <295600.rc1523488823@nixpkgs.nixlore.dev>
In-Reply-To: <295600.patch.df4ffc959dda@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.patch.df4ffc959dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1523488823
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    runHook preBuild
> +
> +    pushd internal/frontend/bridge-gui
> +    cmake --build build --verbose
> +    popd
> +
> +    runHook postBuild
> +  '';

```suggestion
  sourceRoot = "source/internal/frontend/bridge-gui";

  postPatch = ''
    # bypass `vcpkg` by deleting lines that `include` BridgeSetup.cmake
    find . -type f -name "CMakeLists.txt" -exec sed -i "/BridgeSetup\\.cmake/d" {} \;

    # modify DeployLinux.cmake to use the available ICU version
    sed -i 's/libicu\(i18n\|uc\|data\)\.so\.56/libicu\1.so/g' bridge-gui/DeployLinux.cmake
  '';
```

Setting `sourceRoot` directly avoids the boilerplate.
Not sure why `QT_PLUGIN_PATH` needs to be specified? (edit: I've removed it, as the qt6 wrapper hook should just work)

Naturally `installPhase` and the patches will also have to be updated accordingly, as relative dirs will be changed.
