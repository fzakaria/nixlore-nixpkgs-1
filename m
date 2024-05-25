From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmtime: fix build on aarch64
Date: Sat, 25 May 2024 12:18:58 +0000
Message-ID: <314409.rc1614627954@nixpkgs.nixlore.dev>
In-Reply-To: <314409.rc1614422587@nixpkgs.nixlore.dev>
References: <314409@nixpkgs.nixlore.dev> <314409.rc1614422587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314409#discussion_r1614627954
X-GitHub-Login: ereslibre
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

Yes, this is in purpose. They were failing on Hydra because they were missing this CPU features due to being virtualized. So adding these checks made them green -- skipped where they were going to be red.

I agree on prioritizing fixing this, I will take care of cleaning up; it has been a while of me just bumping versions without double checking that everything was sound.
