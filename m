From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.prqlr: fixed build
Date: Sat, 01 Mar 2025 21:57:35 +0000
Message-ID: <385934.rc1976497867@nixpkgs.nixlore.dev>
In-Reply-To: <385934.patch.f844914928b1@nixpkgs.nixlore.dev>
References: <385934@nixpkgs.nixlore.dev> <385934.patch.f844914928b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385934#discussion_r1976497867
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1165,6 +1166,10 @@ let
>        postPatch = "patchShebangs configure";
>      });
>  
> +   prqlr = old.prqlr.overrideAttrs (attrs: {
> +      postPatch = "patchShebangs configure";

Very good placement of patchShebangs.
