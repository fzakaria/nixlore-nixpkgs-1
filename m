From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 27.3.5 -> 28.1.0
Date: Sun, 24 Dec 2023 11:08:28 +0000
Message-ID: <274692.rc1435805767@nixpkgs.nixlore.dev>
In-Reply-To: <274692.patch.68dced8dc74e@nixpkgs.nixlore.dev>
References: <274692@nixpkgs.nixlore.dev> <274692.patch.68dced8dc74e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274692#discussion_r1435805767
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -48,23 +48,28 @@
> [...]
>  buildNpmPackage rec {
> -  pname = if set != null then "iosevka-${set}" else "iosevka";
> -  version = "27.3.5";
> +  pname =
> +    if !pre28
> +    then if set != null then "Iosevka${set}" else "Iosevka"
> +    else if set != null then "iosevka-${set}" else "iosevka";
> +

Perhaps this pre28 stuff can just be moved into the comfy package? As `buildNpmPackage` doesn't support function based derivations (i.e. `stdenv.mkDerivation (finalAttrs: ...)`) we can't really have an elegant solution here.
