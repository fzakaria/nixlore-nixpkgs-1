From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cupy: 13.0->13.2, patch to find libcudart-static
Date: Fri, 05 Jul 2024 13:59:22 +0000
Message-ID: <324672.rc1666845422@nixpkgs.nixlore.dev>
In-Reply-To: <324672.rc1666066322@nixpkgs.nixlore.dev>
References: <324672@nixpkgs.nixlore.dev> <324672.rc1666066322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324672#discussion_r1666845422
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -41,16 +42,27 @@ let
> [...]
> +    hash = "sha256-vZAtpIZztmsYeJeuq7yl7kgZse2azrIM3efHDmUswJI=";
> +    fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url =
> +        "https://patch-diff.githubusercontent.com/raw/cfhammill/cupy/pull/1.patch";

fixed.
