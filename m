From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsc: remove axv2 when building on non x86 system
Date: Fri, 08 Nov 2024 17:25:21 +0000
Message-ID: <354473.rc1834796630@nixpkgs.nixlore.dev>
In-Reply-To: <354473.patch.d339f93f3225@nixpkgs.nixlore.dev>
References: <354473@nixpkgs.nixlore.dev> <354473.patch.d339f93f3225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354473#discussion_r1834796630
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsc/package.nix b/pkgs/by-name/bs/bsc/package.nix
> @@ -20,17 +20,22 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
>  
> +  postPatch = lib.optional (!stdenv.hostPlatform.isx86) ''
> +    sed -i '/-mavx2/d' makefile

looking at the makefile this or a patch is probably the best way to remove that item.
I'd say substituteInPlace with the replace fail flag would be more resilient.
