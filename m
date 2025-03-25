From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Tue, 25 Mar 2025 09:54:47 +0000
Message-ID: <385706.rc2011730921@nixpkgs.nixlore.dev>
In-Reply-To: <385706.rc2005338793@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev> <385706.rc2005338793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#discussion_r2011730921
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

Would have been nice to have a bit more detail — "causes problems" isn't going to be very helpful for future readers — but I won't delay this any more.
