From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Thu, 31 Oct 2024 19:31:04 +0000
Message-ID: <352419.rc1825068558@nixpkgs.nixlore.dev>
In-Reply-To: <352419.rc1823066806@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev> <352419.rc1823066806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#discussion_r1825068558
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -25,12 +25,14 @@ stdenv.mkDerivation {
> [...]
>  
>  ::: {.note}
> -Qt 6 graphical applications should also include `qtwayland` in `buildInputs` on Linux (but not on platforms e.g. Darwin, where `qtwayland` is not available), to ensure the Wayland platform plugin is available.
>  
> -This may become default in the future, see [NixOS/nixpkgs#269674](https://github.com/NixOS/nixpkgs/pull/269674).
> +`wrapQtAppsHook` will propagate `qtwayland` to ensure the Wayland platform plugin is available, which is useful for graphical applications.
> +
> +`wrapQtAppsNoGuiHook` will not propagate any qt components to reduce closure size for purely command-line applications.

"additional qt components", I propose.
