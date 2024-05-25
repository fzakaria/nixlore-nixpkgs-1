From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmtime: fix build on aarch64
Date: Sat, 25 May 2024 08:29:03 +0000
Message-ID: <314409.rc1614462053@nixpkgs.nixlore.dev>
In-Reply-To: <314409.rc1614418465@nixpkgs.nixlore.dev>
References: <314409@nixpkgs.nixlore.dev> <314409.rc1614418465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314409#discussion_r1614462053
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
> @@ -21,11 +21,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  doCheck = with stdenv.buildPlatform;
> +    # SIMD tests are only executed on platforms that support all
> +    # required processor features (e.g. SSE3, SSSE3 and SSE4.1 on x86_64):
> +    # https://github.com/bytecodealliance/wasmtime/blob/v9.0.0/cranelift/codegen/src/isa/x64/mod.rs#L220
> +    (isx86_64 -> sse3Support && ssse3Support && sse4_1Support) &&
> +    # The dependency `wasi-preview1-component-adapter` fails to build because of:
> +    # error: linker `rust-lld` not found
> +    !isAarch64;

ofborg also reported the same failure on aarch64-linux hence why I pushed the 2nd commit: https://github.com/NixOS/nixpkgs/pull/314409/commits/cbb848547a29a483935ee3baff3813a988698756.
