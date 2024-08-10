From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: improve gcc compatibility
Date: Sat, 10 Aug 2024 21:41:40 +0000
Message-ID: <330316.rc1712747702@nixpkgs.nixlore.dev>
In-Reply-To: <330316.rc1694914368@nixpkgs.nixlore.dev>
References: <330316@nixpkgs.nixlore.dev> <330316.rc1694914368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330316#discussion_r1712747702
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

> Misconfigured version scripts can be considered a bug in application code,

How do version script affect the runtime?

> Leaving symbols undefined causes crashes and undefined behavior if wrong/nonexistent symbols are called during runtime

Wouldn't that affect the behavior under GCC as well?

> Such issues have long been fixed so there shouldn't be a reason to disable this anymore, at least not by default.

So we should use it only under packages which break? What should we do when packages refuse to fix it upstream?
