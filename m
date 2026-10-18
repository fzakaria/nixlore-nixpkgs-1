From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmtime: fix build on aarch64
Date: Sun, 18 Oct 2026 08:50:19 +0000
Message-ID: <314409.rc4306405503@nixpkgs.nixlore.dev>
In-Reply-To: <314409.rc1614422587@nixpkgs.nixlore.dev>
References: <314409@nixpkgs.nixlore.dev> <314409.rc1614422587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314409#discussion_r4306405503
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
> @@ -21,11 +21,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  doCheck = with stdenv.buildPlatform; (isx86_64 -> sse3Support && ssse3Support && sse4_1Support);
> -  cargoTestFlags = ["--package" "wasmtime-runtime"];
> +  # rustfmt is brought into scope to fix the following
> +  #   warning: cranelift-codegen@0.108.0:
> +  #   Failed to run `rustfmt` on ISLE-generated code: Os
> +  #   { code: 2, kind: NotFound, message: "No such file or directory" }
> +  nativeBuildInputs = [ rustfmt ];
> +

> Presumably because those machines don't satisfy `sse3Support && ssse3Support && sse4_1Support`.

> They were failing on Hydra because they were missing this CPU features due to being virtualized.

Nix won't guess instruction set extension from the `/proc/cpuinfo` or CPUID like what [`glibc-hwcaps`](https://lobste.rs/s/ijyz5o/easy_dynamic_dispatch_using_glibc) does as it's a impurity, so any builder must explicitly set their [`nixpkgs.{hostPlatform,localSystem}.gcc.arch`](https://wiki.nixos.org/wiki/Build_flags) to support these features:
https://github.com/NixOS/nixpkgs/blob/2af7b540898e4fd04a367832a79f567baebd9c10/lib/systems/architectures.nix#L624-L626
https://github.com/NixOS/nixpkgs/blob/2af7b540898e4fd04a367832a79f567baebd9c10/lib/systems/architectures.nix#L8-L15
Currently we are still on the baseline [`x86-64` level](https://en.opensuse.org/X86-64_microarchitecture_levels) without SSE3 SSSE3 SSE4.1 extensions: https://discourse.nixos.org/t/pre-rfc-gradual-transition-of-nixos-x86-64-baseline-to-x86-64-v3-with-an-intermediate-step-to-x86-64-v2/35924 #202526
