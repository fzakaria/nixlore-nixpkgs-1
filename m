From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove hardcoded /build
Date: Sat, 03 Aug 2024 11:13:34 +0000
Message-ID: <331855.rc1702703482@nixpkgs.nixlore.dev>
In-Reply-To: <331855.patch.51a8c236fee9@nixpkgs.nixlore.dev>
References: <331855@nixpkgs.nixlore.dev> <331855.patch.51a8c236fee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331855#discussion_r1702703482
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -178,7 +178,7 @@ buildPythonPackage rec {
>  
>    preCheck = ''
>      # build/temp* refers to build_ext.build_temp (looked up in the build logs)
> -    (cd /build/source/python/build/temp* ; ctest)
> +    (cd ./build/temp* ; ctest)

Have you verified that this actually works on locations other than /build and isn't just relative to `/`?
