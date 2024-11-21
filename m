From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Thu, 21 Nov 2024 05:43:27 +0000
Message-ID: <331011.rc1851392710@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1851304352@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1851304352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1851392710
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -68,24 +132,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          "${targetPlatform.parsed.cpu.name}-${targetPlatform.parsed.kernel.name}-${targetPlatform.parsed.abi.name}"
> +        ]
> +        ++ lib.optional (
> +          targetPlatform.isLinux && !(targetPackages.isStatic or false)
> +        ) "-Wl,-dynamic-linker=${targetPackages.stdenv.cc.bintools.dynamicLinker}";
>      };
> +
> +    stdenv = callPackage ./stdenv.nix { zig = finalAttrs.finalPackage; };

Fixed
