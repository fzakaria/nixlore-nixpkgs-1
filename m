From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:14:31 +0000
Message-ID: <406740.rc2125096778@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124346807@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124346807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125096778
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/columnar.nix b/pkgs/development/cuda-modules/_cuda/db/columnar.nix
> @@ -0,0 +1,91 @@
> +let
> +  lib = import libPath;
> +  inherit (import ./nixpkgs_paths.nix) libPath;
> +  inherit (lib.types) attrsOf enum;
> +in
> +rec {
> +  unit = 1;

> multiplication/addition

Didn't mean any such connotations, just the word's root: https://en.wiktionary.org/wiki/unit https://en.wiktionary.org/wiki/unity

> thoughts on using `{}` or `[]`

As we discussed on the call, I also like `{}` and `true`. You provided this reference for interning which suggests `{}` is not a singleton: https://github.com/NixOS/nix/blob/fad975b58f8a601c23029617ae0d0855a54b9b9d/src/libexpr/eval.cc#L338-L345.

Replace everything with `[]`?
