From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: fix build on darwin
Date: Sat, 16 Dec 2023 18:57:44 +0000
Message-ID: <271551.rc1428888218@nixpkgs.nixlore.dev>
In-Reply-To: <271551.rc1412734256@nixpkgs.nixlore.dev>
References: <271551@nixpkgs.nixlore.dev> <271551.rc1412734256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271551#discussion_r1428888218
X-GitHub-Login: marsam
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

Good point.
I'll merge this PR since it seems to be affecting multiple users, and I'll take a proper look after holidays.
