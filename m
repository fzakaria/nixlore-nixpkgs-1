From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove hardcoded /build
Date: Sat, 03 Aug 2024 14:28:26 +0000
Message-ID: <331855.rc1702791364@nixpkgs.nixlore.dev>
In-Reply-To: <331855.rc1702703482@nixpkgs.nixlore.dev>
References: <331855@nixpkgs.nixlore.dev> <331855.rc1702703482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331855#discussion_r1702791364
X-GitHub-Login: pbsds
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

i based it on 

https://github.com/NixOS/nixpkgs/blob/58df299b0de456c0019c3fd465eca1556f2045fe/pkgs/development/python-modules/triton/default.nix#L156
