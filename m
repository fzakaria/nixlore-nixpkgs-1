From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.tblgen: Fix 12/13/14 build
Date: Sat, 21 Dec 2024 23:10:26 +0000
Message-ID: <366355.rc1894700766@nixpkgs.nixlore.dev>
In-Reply-To: <366355.rc1894696003@nixpkgs.nixlore.dev>
References: <366355@nixpkgs.nixlore.dev> <366355.rc1894696003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366355#discussion_r1894700766
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
> @@ -60,6 +61,17 @@ let
>      src = src';
>      sourceRoot = "${src.name}/llvm";
>  
> +    postPatch = ''
> +      (
> +        cd ../clang
> +        chmod u+rwX -R .
> +        for p in ${toString clangPatches}

I think it's definitely safe with respect to spaces, assuming everything in the list is a Nix store path. What I dislike about `toString` is how it behaves with other Nix datatypes, and how it doesn't express the constraints of taking a list of things and rendering it in bash so that it could be iterated over.

My ideal replacement -- which doesn't exist, as far as I'm aware -- would assert things about the incoming Nix values, and only then land them into the string.
