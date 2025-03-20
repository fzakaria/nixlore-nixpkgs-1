From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Thu, 20 Mar 2025 11:01:27 +0000
Message-ID: <385706.rc2005338793@nixpkgs.nixlore.dev>
In-Reply-To: <385706.patch.3b56cf6ff829@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev> <385706.patch.3b56cf6ff829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#discussion_r2005338793
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -932,18 +932,12 @@ let
> [...]
> -          nixSupport.cc-cflags =
> -            [ "-nostartfiles" ]
> -            ++ lib.optional (
> -              lib.versionAtLeast metadata.release_version "15" && stdenv.targetPlatform.isWasm
> -            ) "-fno-exceptions";
> +          nixSupport.cc-cflags = lib.optional (
> +            lib.versionAtLeast metadata.release_version "15" && stdenv.targetPlatform.isWasm
> +          ) "-fno-exceptions";

Maybe this should be its own commit with its own explanation?  The motivation is that this was added for pkgsLLVM, but doesn't seem to be necessary any more and is causing problems where clang errors on arguments that don't do anything.
