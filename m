From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.libusermetrics: 1.3.0 -> 1.3.1, simplify checkPhase
Date: Sun, 22 Oct 2023 14:42:48 +0000
Message-ID: <262622.rc1367917765@nixpkgs.nixlore.dev>
In-Reply-To: <262622.rc1367907776@nixpkgs.nixlore.dev>
References: <262622@nixpkgs.nixlore.dev> <262622.rc1367907776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262622#discussion_r1367917765
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/libusermetrics/default.nix b/pkgs/desktops/lomiri/development/libusermetrics/default.nix
> @@ -98,15 +98,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  checkPhase = ''
> -    runHook preCheck
> -
> -    export QT_PLUGIN_PATH=${lib.getBin qtbase}/lib/qt-${qtbase.version}/plugins/
> -    export QML2_IMPORT_PATH=${lib.getBin qtdeclarative}/lib/qt-${qtbase.version}/qml/
> -    dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf -- \
> -      make test "''${enableParallelChecking:+-j $NIX_BUILD_CORES}"

Tests are still being executed, and do run on OfBorg.

```
[100%] Built target usermetricsoutput-unit-tests
running tests
[...]
make[3]: Entering directory '/build/source/build'
/nix/store/5h0akwq4cwlc3yp92i84nfgcxpv5xv79-cmake-3.26.4/bin/ctest --force-new-ctest-process --output-on-failure
Test project /build/source/build
```

What we are no longer doing is *manually* executing them under `dbus-run-session`, because relying on the regular `checkPhase` seems to work just fine for this package.
