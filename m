From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: fix loongarch64-linux build
Date: Wed, 11 Jun 2025 19:03:41 +0000
Message-ID: <415486.rc2140880055@nixpkgs.nixlore.dev>
In-Reply-To: <415486.rc2140355119@nixpkgs.nixlore.dev>
References: <415486@nixpkgs.nixlore.dev> <415486.rc2140355119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415486#discussion_r2140880055
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lkl/default.nix b/pkgs/applications/virtualization/lkl/default.nix
> @@ -96,6 +96,12 @@ stdenv.mkDerivation {
>    # symbol lookup error: liblkl-hijack.so: undefined symbol: __aarch64_ldadd4_sync
>    env.NIX_CFLAGS_LINK = "-lgcc_s";
>  
> +  # Fixes the following error when linking on loongarch64-linux:
> +  # ld: tools/lkl/liblkl.a(lkl.o): relocation R_LARCH_PCREL20_S2 overflow 0x200090
> +  # ld: recompile with 'gcc -mno-relax' or 'as -mno-relax' or 'ld --no-relax'
> +  # ld: final link failed: bad value
> +  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLoongArch64 "--no-relax";

Probably not: https://github.com/bminor/binutils-gdb/commit/6f779908fd6d7c85197ab13949a9dc5e6d4f1458
