From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cairosvg: 2.7.1 -> 2.8.2
Date: Fri, 23 May 2025 20:58:03 +0000
Message-ID: <410268.rc2105412293@nixpkgs.nixlore.dev>
In-Reply-To: <410268.patch.8493b639e188@nixpkgs.nixlore.dev>
References: <410268@nixpkgs.nixlore.dev> <410268.patch.8493b639e188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410268#discussion_r2105412293
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairosvg/default.nix b/pkgs/development/python-modules/cairosvg/default.nix
> @@ -59,7 +57,7 @@ buildPythonPackage rec {
>  
>    meta = {
>      homepage = "https://cairosvg.org";
> -    changelog = "https://github.com/Kozea/CairoSVG/releases/tag/${version}";
> +    changelog = "https://github.com/Kozea/CairoSVG/releases/tag/${src.tag}";

IMO it's better to have a little repetition (e.g: write `v${version}` in `src` and `meta`), rather than use `src.tag` and run into #367739.

`buildPython{Package,Application}` don't yet support `finalAttrs`, but I'd still err on the side of caution so that there is not risk of running into this issue in the future when it does.
