From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.libusermetrics: 1.3.0 -> 1.3.1, simplify checkPhase
Date: Sun, 22 Oct 2023 13:37:08 +0000
Message-ID: <262622.rc1367907776@nixpkgs.nixlore.dev>
In-Reply-To: <262622.patch.70ac85e5ae06@nixpkgs.nixlore.dev>
References: <262622@nixpkgs.nixlore.dev> <262622.patch.70ac85e5ae06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262622#discussion_r1367907776
X-GitHub-Login: Stunkymonkey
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

you are no longer executing the tests. why?
