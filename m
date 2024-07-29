From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: improve gcc compatibility
Date: Mon, 29 Jul 2024 13:44:47 +0000
Message-ID: <330316.rc1695270339@nixpkgs.nixlore.dev>
In-Reply-To: <330316.rc1694914368@nixpkgs.nixlore.dev>
References: <330316@nixpkgs.nixlore.dev> <330316.rc1694914368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330316#discussion_r1695270339
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -436,10 +436,16 @@ let
> [...]
> +              "-Wno-unused-private-field"
> +              "-Wno-implicit-function-declaration"
> +            ];
>            nixSupport.cc-ldflags = lib.optionals (
>              !stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isFreeBSD
> -          ) [ "-L${targetLlvmLibraries.libunwind}/lib" ];
> +          ) [ "-L${targetLlvmLibraries.libunwind}/lib" ]
> +            ++ lib.optional (lib.versionAtLeast metadata.release_version "17") "--undefined-version";

yeah, this doesn't seem like a proper solution to me. people use clang because if the additional checks. removing `Wno-implicit-function-declaration` makes it easier to write broken C code. seeing this. i would not use clang from nixpkgs for my project.

`unused-function` and `unused-private-field` are more benign but also things i would want enabled in my projects.

i think just doing `-Wno-xxx` completely disables the warning as well, which is not good. `-Wno-error=xxxx` would be better so at least the warnings are still there.

idk -- for the hardening flags one can turn them on or off by setting various attributes or env vars. maybe some attributes / env to be able to disable / enable a class of errors. perhaps just a list of packages that need the errors disabled and then can disable the errors just for them.

disabling them by default cripples clang. what do other distributions do?
