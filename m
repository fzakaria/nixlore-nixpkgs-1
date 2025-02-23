From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeRustPlatform: hygenic splicing
Date: Sun, 23 Feb 2025 11:33:05 +0000
Message-ID: <384493.rc1966750526@nixpkgs.nixlore.dev>
In-Reply-To: <384493.patch.c489a3a09a9d@nixpkgs.nixlore.dev>
References: <384493@nixpkgs.nixlore.dev> <384493.patch.c489a3a09a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384493#discussion_r1966750526
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
> @@ -1,39 +1,46 @@
> [...]
> +  pkgsTargetTarget,
>  }@prev:
>  
>  {
>    rustc,
>    cargo,
>    cargo-auditable ? prev.cargo-auditable,
> -  stdenv ? prev.stdenv,

Overriding `stdenv` like this doesn't really work in practice. Imo this should be removed at least until we figure out how to override it properly. Firstly because there isn't one stdenv when cross-compiling. And secondly because `stdenv` is coupled too strongly in a few places that I haven't been able to unravel.

I attempted to replace it with a function like `stdenvSeletor = pkgs: pkgs.stdenv` which would allow you to select `stdenv` depending on the context (e.g. `pkgsTargetTarget` vs `pkgs`), but that didn't work very well either.
