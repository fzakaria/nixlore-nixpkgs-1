From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] make-derivation.nix: Factor out `makeDerivationArgument`
Date: Sat, 16 Mar 2024 19:14:09 +0000
Message-ID: <295378.c2002094487@nixpkgs.nixlore.dev>
In-Reply-To: <295378@nixpkgs.nixlore.dev>
References: <295378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295378#issuecomment-2002094487
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this change may have broke `config.checkMetaRecursively`?
```nix
let
  pkgs = import <nixpkgs> {
    config.checkMetaRecursively = true;
  };
  testdrv = pkgs.stdenv.mkDerivation {
    name = "hi";
    buildCommand = ''
      touch $out
    '';
  };
in testdrv
```
> :; nix eval --json --impure -f test.nix meta
> error: attribute 'nativeBuildInputs' missing
> at pkgs/stdenv/generic/make-derivation.nix:559:18:
> 559|     references = attrs.nativeBuildInputs ++ attrs.buildInputs
