From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] qt6.wrapQtAppsHook: propagate qtwayland, qtbase; qt6.wrapQtAppsNoGuiHook: init
Date: Wed, 07 Aug 2024 21:23:25 +0000
Message-ID: <333012.rc1707935300@nixpkgs.nixlore.dev>
In-Reply-To: <333012.rc1707318035@nixpkgs.nixlore.dev>
References: <333012@nixpkgs.nixlore.dev> <333012.rc1707318035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333012#discussion_r1707935300
X-GitHub-Login: eclairevoyant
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

Don't know honestly, I actually dislike the gist of this PR bc propagating deps is just cementing the cross-comp problems we have.

I'm just keeping this out there hoping a better idea comes through, lol
