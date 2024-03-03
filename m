From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 16.0.0 -> 17.0.1
Date: Sun, 03 Mar 2024 15:01:33 +0000
Message-ID: <291572.rc1510293903@nixpkgs.nixlore.dev>
In-Reply-To: <291572.patch.c44d62d24d37@nixpkgs.nixlore.dev>
References: <291572@nixpkgs.nixlore.dev> <291572.patch.c44d62d24d37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291572#discussion_r1510293903
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -84,6 +87,7 @@ stdenv.mkDerivation rec {
>      libjpeg
>      eigen
>      openblas
> +    flatbuffers

I think flatbuffers is a code generator, in which case it should be in `nativeBuildInputs` instead. You can build with `strictDeps=true;` to be sure. (you can leave `strictDeps` in the package, that's a good thing)
