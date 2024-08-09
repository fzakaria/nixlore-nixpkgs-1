From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] qt6.wrapQtAppsHook: propagate qtwayland, qtbase; qt6.wrapQtAppsNoGuiHook: init
Date: Fri, 09 Aug 2024 14:37:20 +0000
Message-ID: <333012.rc1711587283@nixpkgs.nixlore.dev>
In-Reply-To: <333012.rc1707318035@nixpkgs.nixlore.dev>
References: <333012@nixpkgs.nixlore.dev> <333012.rc1707318035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333012#discussion_r1711587283
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -25,12 +25,14 @@ stdenv.mkDerivation {
> [...]
> -Any Qt package should include `wrapQtAppsHook` in `nativeBuildInputs`, or explicitly set `dontWrapQtApps` to bypass generating the wrappers.
> +Any Qt package should include `wrapQtAppsHook` (or `wrapQtAppsNoGuiHook`) in `nativeBuildInputs`, or explicitly set `dontWrapQtApps` to bypass generating the wrappers.
>  
>  ::: {.note}
> -Qt 6 graphical applications should also include `qtwayland` in `buildInputs` on Linux (but not on platforms e.g. Darwin, where `qtwayland` is not available), to ensure the Wayland platform plugin is available.
>  
> -This may become default in the future, see [NixOS/nixpkgs#269674](https://github.com/NixOS/nixpkgs/pull/269674).
> +`wrapQtAppsHook` will propagate `qtwayland` to ensure the Wayland platform plugin is available. This is useful for graphical applications. On platforms that do not support qtwayland (e.g., Darwin), only `qtbase` will be propagated.

> Okay, I realised why it's propagating `qt5.qtbase.dev`, it's for `qmake`. But the way they propagated it, the wrong arch's setup hook gets chosen and then the build fails (during cross).

I too don't understand why do you want to propagate `qtbase.dev` and `qtwayland.dev`... and how is that related to qmake...
