From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Wed, 02 Jul 2025 09:14:45 +0000
Message-ID: <420797.rc2179550001@nixpkgs.nixlore.dev>
In-Reply-To: <420797.rc2179518283@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev> <420797.rc2179518283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#discussion_r2179550001
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -260,6 +260,9 @@ stdenv.mkDerivation (finalAttrs: {
>        # https://github.com/NixOS/nixpkgs/issues/311930
>        "--llvm-libunwind=${if withBundledLLVM then "in-tree" else "system"}"
>        "--enable-use-libcxx"
> +    ]
> +    ++ optionals (!stdenv.targetPlatform.isx86_32) [
> +      "--set rust.frame-pointers"

(`L` means localSystem, `C` means crossSystem, `(b, h, t)` means `(build = b, host = h, target = t)`)

This option cannot be set per target. However, for a cross rustc build, due to the way `fastCross` is designed, this works out just fine:

- The compiler is compiled as `(L, L, L)`, which means `rust.frame-pointers` on rustc itself according to L
- `std` is compiled as `(L, L, C)`, which means `rust.frame-pointers` on std is set according to C
- Even if we go a step further and do a slow cross `(L, C, C)`, both rustc and std has `rust.frame-pointers` set according to C

I should probably add an option to explain that this depends on the way `fastCross` works
