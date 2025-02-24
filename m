From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flite: fix building with clang + glibc
Date: Mon, 24 Feb 2025 18:57:03 +0000
Message-ID: <384700.rc1968242745@nixpkgs.nixlore.dev>
In-Reply-To: <384700.rc1967228566@nixpkgs.nixlore.dev>
References: <384700@nixpkgs.nixlore.dev> <384700.rc1967228566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384700#discussion_r1968242745
X-GitHub-Login: RossComputerGuy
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

Does glibc even support macOS? I do agree on the `#define const` but it's a patch that's not made the author of this PR and we're "tracking" that patch. Ideally, we'd want to push that concern with the patch with the author of it.
