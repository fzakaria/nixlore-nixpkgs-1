From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] darwin: set the minimum version to macOS 11.3; nixos/doc/rl-2505: announce macOS version support policy
Date: Sat, 16 Nov 2024 20:25:37 +0000
Message-ID: <352129.rc1845233758@nixpkgs.nixlore.dev>
In-Reply-To: <352129.patch.98d5c93e0afc@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev> <352129.patch.98d5c93e0afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129#discussion_r1845233758
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -47,13 +46,7 @@ let
> [...]
> -  # Sanitizers require 10.13 or newer. Instead of disabling them for most x86_64-darwin users,
> -  # build them with a newer SDK and the default (10.12) deployment target.
> -  apple-sdk' =
> -    if lib.versionOlder (lib.getVersion apple-sdk) "10.13" then
> -      apple-sdk_10_13.override { enableBootstrap = true; }
> -    else
> -      apple-sdk.override { enableBootstrap = true; };
> +  apple-sdk' = apple-sdk.override { enableBootstrap = true; };

This should be unnecessary because compiler-rt is built with the bootstrap stdenv on Darwin. This stuff was a workaround for the fact the 10.12 SDK is just too old now.
