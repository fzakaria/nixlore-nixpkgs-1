From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpackages.RcppCGAL: fixed build
Date: Fri, 01 Mar 2024 22:04:35 +0000
Message-ID: <289775.rc1509616805@nixpkgs.nixlore.dev>
In-Reply-To: <289775.patch.1c29e8e6a075@nixpkgs.nixlore.dev>
References: <289775@nixpkgs.nixlore.dev> <289775.patch.1c29e8e6a075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289775#discussion_r1509616805
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -990,6 +990,10 @@ let
>        preConfigure = "patchShebangs configure";
>      });
>  
> +    RcppCGAL = old.RcppCGAL.overrideAttrs (attrs: {
> +      preConfigure = "patchShebangs configure";

```suggestion
      postPatch = "patchShebangs configure";
```
As discussed, it's better placed in patch
