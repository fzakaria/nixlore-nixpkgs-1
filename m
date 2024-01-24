From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stratisd: fix build due to unused imports
Date: Wed, 24 Jan 2024 00:05:06 +0000
Message-ID: <283324.rc1464135650@nixpkgs.nixlore.dev>
In-Reply-To: <283324.patch.ebf324e46442@nixpkgs.nixlore.dev>
References: <283324@nixpkgs.nixlore.dev> <283324.patch.ebf324e46442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283324#discussion_r1464135650
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/stratisd/default.nix b/pkgs/tools/filesystems/stratisd/default.nix
> @@ -43,6 +44,22 @@ stdenv.mkDerivation rec {
>      };
>    };
>  
> +  patches = [
> +    # Can be removed with the next release after v. 3.6.3
> +    (fetchpatch {
> +      name = "./remove-unused-imports.patch";

```suggestion
      name = "remove-unused-imports.patch";
```
