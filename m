From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: improve gcc compatibility
Date: Mon, 29 Jul 2024 13:19:02 +0000
Message-ID: <330316.rc1695221552@nixpkgs.nixlore.dev>
In-Reply-To: <330316.rc1694914368@nixpkgs.nixlore.dev>
References: <330316@nixpkgs.nixlore.dev> <330316.rc1694914368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330316#discussion_r1695221552
X-GitHub-Login: RossComputerGuy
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

These are actually marked as errors by default by Clang, we disable them so we can actually build packages and not have a million PR's.
