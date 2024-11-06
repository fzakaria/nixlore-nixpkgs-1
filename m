From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Wed, 06 Nov 2024 19:33:24 +0000
Message-ID: <352419.rc1831603910@nixpkgs.nixlore.dev>
In-Reply-To: <352419.patch.c8aec3b28a36@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev> <352419.patch.c8aec3b28a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#discussion_r1831603910
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -25,12 +25,14 @@ stdenv.mkDerivation {
> [...]
> -Any Qt package should include `wrapQtAppsHook` in `nativeBuildInputs`, or explicitly set `dontWrapQtApps` to bypass generating the wrappers.
> +Any Qt package should include `wrapQtAppsHook` or `wrapQtAppsNoGuiHook` in `nativeBuildInputs`, or explicitly set `dontWrapQtApps` to bypass generating the wrappers.
>  
>  ::: {.note}
> -Qt 6 graphical applications should also include `qtwayland` in `buildInputs` on Linux (but not on platforms e.g. Darwin, where `qtwayland` is not available), to ensure the Wayland platform plugin is available.
>  
> -This may become default in the future, see [NixOS/nixpkgs#269674](https://github.com/NixOS/nixpkgs/pull/269674).
> +`wrapQtAppsHook` propagates plugins and QML from `qtbase` and `qtwayland` to ensure the Wayland platform plugin is available, which is required for graphical applications to run under wayland on non-Qt based desktops. On platforms that do not support `qtwayland` (e.g. Darwin), only plugins and QML `qtbase` will be propagated.

qtbase can't contain QML, as it's a dependency of qtdeclarative. Also, "QML components" is probably the more correct term. Also, Wayland, capitalized. Sorry if I'm nitpicking too much.
