From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Wed, 02 Jul 2025 09:00:00 +0000
Message-ID: <420797.rc2179518283@nixpkgs.nixlore.dev>
In-Reply-To: <420797.patch.e47867c5e3a1@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev> <420797.patch.e47867c5e3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#discussion_r2179518283
X-GitHub-Login: alyssais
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

Wouldn't we also want to disable this on x86_32 hosts, or does that not matter? Can it not be set per target?
