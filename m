From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakasi: avoid an implicit declaration of `exit`
Date: Sun, 29 Dec 2024 13:50:50 +0000
Message-ID: <368909.rc1899135687@nixpkgs.nixlore.dev>
In-Reply-To: <368909.patch.1cc583ea184d@nixpkgs.nixlore.dev>
References: <368909@nixpkgs.nixlore.dev> <368909.patch.1cc583ea184d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368909#discussion_r1899135687
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakasi/package.nix b/pkgs/by-name/ka/kakasi/package.nix
> @@ -28,10 +31,18 @@ stdenv.mkDerivation rec {
>      sha256 = "1qry3xqb83pjgxp3my8b1sy77z4f0893h73ldrvdaky70cdppr9f";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "avoid-an-implicit-declaration-of-exit";

nit: We’d generally want patch filenames to end with `.patch` or `.diff`, though there’s no functional change here. (And I think in this case it would have been fine to omit it, as the original URL has an explanatory filename anyway.)

(Non‐blocking, will try to remember to merge even if this is not addressed.)
