From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: fix android prebuilt toolchain
Date: Thu, 10 Oct 2024 11:20:06 +0000
Message-ID: <347095.rc1795236480@nixpkgs.nixlore.dev>
In-Reply-To: <347095.rc1795200449@nixpkgs.nixlore.dev>
References: <347095@nixpkgs.nixlore.dev> <347095.rc1795200449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347095#discussion_r1795236480
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -837,6 +837,21 @@ let
> [...]
> +          libcxx = null;
> +          bintools = bintools';
> +          extraPackages = [ ];
> +          extraBuildCommands = mkExtraBuildCommands0 cc;
> +        }
> +        // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "14") {
> +          nixSupport.cc-cflags = lib.optional (
> +            lib.versionAtLeast metadata.release_version "15" && stdenv.targetPlatform.isWasm

Ok.
