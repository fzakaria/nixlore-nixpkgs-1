From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: fix build on darwin
Date: Sat, 02 Dec 2023 06:29:04 +0000
Message-ID: <271551.rc1412734256@nixpkgs.nixlore.dev>
In-Reply-To: <271551.patch.ffa8947f4aec@nixpkgs.nixlore.dev>
References: <271551@nixpkgs.nixlore.dev> <271551.patch.ffa8947f4aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271551#discussion_r1412734256
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
> @@ -122,6 +122,11 @@ in stdenv.mkDerivation {
>    outputs = [ "out" "installer" ];
>    setOutputFlags = false;
>  
> +  # Work around https://github.com/NixOS/nixpkgs/issues/166205.
> +  env = lib.optionalAttrs stdenv.cc.isClang {
> +    NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";

this links `libc++abi.dyl-whatever` into all linked objects. unfortunately, that adds c++abi to opam-installer, which seems undesirable given it doesn't link to libc++.

i don't have a better solution tho. tried to modify `src_ext/dune-local/src/dune_rules/cxx_flags.ml` to add '-lc++abi' to '-lc++' after it is generated in postConfigure but that seems to do nothing -- didn't realize anyone else was working on it.
