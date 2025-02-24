From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flite: fix building with clang + glibc
Date: Mon, 24 Feb 2025 08:56:06 +0000
Message-ID: <384700.rc1967228566@nixpkgs.nixlore.dev>
In-Reply-To: <384700.patch.63ebbb018f9f@nixpkgs.nixlore.dev>
References: <384700@nixpkgs.nixlore.dev> <384700.patch.63ebbb018f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384700#discussion_r1967228566
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flite/package.nix b/pkgs/by-name/fl/flite/package.nix
> @@ -27,19 +27,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      })
> +    ]
> +    # Fixes (fortified) builds with clang against glibc >= 2.40
> +    # https://lists.openembedded.org/g/openembedded-devel/message/111217
> +    # https://github.com/NixOS/nixpkgs/issues/384409
> +    ++ lib.optional (
> +      stdenv.cc.isClang && stdenv.hostPlatform.libc == "glibc"
> +    ) ./0001-Remove-defining-const-as-nothing.patch;

Have you tested on gcc & glibc and clang on macOS? `#define const` is probably something we'd avoid.
