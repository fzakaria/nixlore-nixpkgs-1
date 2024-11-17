From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] darwin: set the minimum version to macOS 11.3; nixos/doc/rl-2505: announce macOS version support policy
Date: Sun, 17 Nov 2024 19:38:07 +0000
Message-ID: <352129.rc1845597232@nixpkgs.nixlore.dev>
In-Reply-To: <352129.rc1845233758@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev> <352129.rc1845233758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129#discussion_r1845597232
X-GitHub-Login: emilazy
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

Fixed, and confirmed that it still bootstraps.
