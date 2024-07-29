From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.http-ece: 1.2.0 -> 1.2.1; modernize
Date: Mon, 29 Jul 2024 11:40:24 +0000
Message-ID: <330771.rc1695066422@nixpkgs.nixlore.dev>
In-Reply-To: <330771.patch.0c54982fa169@nixpkgs.nixlore.dev>
References: <330771@nixpkgs.nixlore.dev> <330771.patch.0c54982fa169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330771#discussion_r1695066422
X-GitHub-Login: emilazy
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

Could you link the PR here?
