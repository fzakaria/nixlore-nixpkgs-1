From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.nanoparquet: fixed build
Date: Sat, 01 Mar 2025 21:54:39 +0000
Message-ID: <385275.rc1976497360@nixpkgs.nixlore.dev>
In-Reply-To: <385275.patch.c14fc535f321@nixpkgs.nixlore.dev>
References: <385275@nixpkgs.nixlore.dev> <385275.patch.c14fc535f321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385275#discussion_r1976497360
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1129,6 +1129,10 @@ let
>        preConfigure = "patchShebangs configure";
>      });
>  
> +    nanoparquet = old.nanoparquet.overrideAttrs (attrs: {
> +      preConfigure = "patchShebangs configure";

```suggestion
      postPatch = "patchShebangs configure";
```
