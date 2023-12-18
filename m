From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: embed paths for cross-compilation toolchains
Date: Mon, 18 Dec 2023 14:49:11 +0000
Message-ID: <274565.rc1430240076@nixpkgs.nixlore.dev>
In-Reply-To: <274565.rc1429366633@nixpkgs.nixlore.dev>
References: <274565@nixpkgs.nixlore.dev> <274565.rc1429366633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274565#discussion_r1430240076
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -37,7 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ] ++ lib.lists.optional enableCrossCompilation
> +    # Set paths for cross-compilation toolchains
> +    (substituteAll {
> +      src = ./002-cross-compilation.patch;
> +      inherit (tools.x86_64) x86_64_ld x86_64_as x86_64_cc;
> +      inherit (tools.aarch64) aarch64_ld aarch64_as aarch64_cc;
> +      inherit (tools.riscv64) riscv64_ld riscv64_as riscv64_cc;
> +    });

Perhaps the whole patch file may be avoided: What `002-cross-compilation.patch` is doing is basically hardcoding the values of make variables. Since the values are given by the `nix` language without the need of a shell, we could maybe use the `makeFlags` array for them.

By doing that, we would avoid patching `.mk` files altogether.
