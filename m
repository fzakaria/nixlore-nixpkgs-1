From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: ignore hook propagated from buildPlatform
Date: Sat, 25 Nov 2023 00:56:29 +0000
Message-ID: <264964.rc1404696250@nixpkgs.nixlore.dev>
In-Reply-To: <264964.patch.6399762ab870@nixpkgs.nixlore.dev>
References: <264964@nixpkgs.nixlore.dev> <264964.patch.6399762ab870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264964#discussion_r1404696250
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -391,6 +391,7 @@ stdenv.mkDerivation (finalAttrs: ({
>    dontStrip = debugSymbols;
>  
>    setupHook = ../hooks/qtbase-setup-hook.sh;
> +  env.qtbase_stdenv = stdenv.outPath;

This overrides env, has to be moved to the env block

```
qtbase-aarch64-unknown-linux-gnu> qxcbcursor.cpp: In constructor 'QXcbCursor::QXcbCursor(QXcbConnection*, QXcbScreen*)':
qtbase-aarch64-unknown-linux-gnu> qxcbcursor.cpp:320:43: error: 'NIXPKGS_LIBXCURSOR' was not declared in this scope
qtbase-aarch64-unknown-linux-gnu>   320 |         QLibrary xcursorLib(QLatin1String(NIXPKGS_LIBXCURSOR), 1);
qtbase-aarch64-unknown-linux-gnu>       |                                           ^~~~~~~~~~~~~~~~~~
```
