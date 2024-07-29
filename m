From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.http-ece: 1.2.0 -> 1.2.1; modernize
Date: Mon, 29 Jul 2024 17:37:22 +0000
Message-ID: <330771.rc1695622186@nixpkgs.nixlore.dev>
In-Reply-To: <330771.rc1695066422@nixpkgs.nixlore.dev>
References: <330771@nixpkgs.nixlore.dev> <330771.rc1695066422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330771#discussion_r1695622186
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/http-ece/default.nix b/pkgs/development/python-modules/http-ece/default.nix
> @@ -18,25 +19,33 @@ buildPythonPackage rec {
> [...]
>  
> -  postPatch = ''
> -    substituteInPlace setup.py \
> -      --replace-fail '"nose",' "" \
> -      --replace-fail '"coverage",' ""
> -  '';
> +  patches = [
> +    (fetchpatch2 {

It's https://github.com/web-push-libs/encrypted-content-encoding/pull/76, and since there's an active discussion currently with the maintainer about merging it, I'll mark this as draft, and if it gets merged I'll update the patch here(or just fetchfromgithub the commit instead)
