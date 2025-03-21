From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Fri, 21 Mar 2025 15:24:11 +0000
Message-ID: <385706.rc2007819011@nixpkgs.nixlore.dev>
In-Reply-To: <385706.rc2005338793@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev> <385706.rc2005338793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#discussion_r2007819011
X-GitHub-Login: RossComputerGuy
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

Commit or comment? I left a comment.
