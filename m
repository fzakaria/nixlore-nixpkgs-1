From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: fix build on musl
Date: Sun, 04 Feb 2024 15:02:28 +0000
Message-ID: <286244.rc1477339743@nixpkgs.nixlore.dev>
In-Reply-To: <286244.rc1477331360@nixpkgs.nixlore.dev>
References: <286244@nixpkgs.nixlore.dev> <286244.rc1477331360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286244#discussion_r1477339743
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -25,6 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-YSZqsa/J1z28YKiyr3PpnS/f9H2ZVE0IV2Dk+mZ7XdE=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isMusl [
> +    ./libgudev-disable-test-double.patch # disable a tests that requires a correct implementation of locales
> +  ];

Probably best to commit the patch rather than fetchpatch-ing, because it might not stick around if they rebase merge and I delete the branch.

(Other patch file also needs to be removed now, btw.)
