From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Wed, 02 Jul 2025 09:46:50 +0000
Message-ID: <420797.rc2179620942@nixpkgs.nixlore.dev>
In-Reply-To: <420797.rc2179518283@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev> <420797.rc2179518283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#discussion_r2179620942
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

Oh no, it seems I misunderstood again. Before https://github.com/rust-lang/rust/pull/141800, the rust std is unconditionally compiled with `-Cforce-frame-pointers=yes`. After (not yet released, targets 1.89), it's `-Cforce-frame-pointers=non-leaf`

Thanks for the catch! I will change it to hostPlatform and add a comment explaining that it cannot be changed for targetPlatform when building std.

FWIW, I think this is a sane decision. Most of rust's std contains generic functions whose codegen is done when building user crates. For those that are not, force enabling frame pointers in std allows frame pointer based backtraces without having to recompile. Given that their goals align with us here, we'll let rustc's bootstrap process handle it. It's a small bummer that leaf frame pointers are gone for std non-generic functions, but I don't think it's very worthwhile to try much harder to go against https://github.com/rust-lang/rust/pull/141800
