From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_lnd_0.18.0_=E2=86=92_0.18.2?=
Date: Mon, 22 Jul 2024 16:37:35 +0000
Message-ID: <329019.c2243377680@nixpkgs.nixlore.dev>
In-Reply-To: <329019@nixpkgs.nixlore.dev>
References: <329019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329019#issuecomment-2243377680
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak thanks! I hate to trouble you, but I still seem stuck on why my `nix-build` command is still giving me lnd 0.18.0 instead of 0.18.2, any advice?
```sh
nix-shell -p $(nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}' --pure) --run "./result/bin/lnd --version" --pure
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'lnd-0.18.2-beta'
         whose name attribute is located at /nix/store/7v1w7191pad8rz4v9dj7xlfcs2kz2m08-nixos-23.11/nixos/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'configurePhase' of derivation 'lnd-0.18.2-beta'

         at /nix/store/7v1w7191pad8rz4v9dj7xlfcs2kz2m08-nixos-23.11/nixos/pkgs/build-support/go/module.nix:157:5:

          156|
          157|     configurePhase = args.configurePhase or (''
             |     ^
          158|       runHook preConfigure

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: invalid SRI hash '131ngxxj2q0wr0lipd1n1s8mzj86r8z830g4rmb7822dzvaa8nnv'
lnd version 0.18.0-beta commit=

cat default.nix 
{ buildGoModule
, fetchFromGitHub
, lib
, go
, tags ? [ "autopilotrpc" "signrpc" "walletrpc" "chainrpc" "invoicesrpc" "watchtowerrpc" "routerrpc" "monitoring" "kvdb_postgres" "kvdb_etcd" ]
}:

buildGoModule rec {
  pname = "lnd";
  version = "0.18.2-beta";

  src = fetchFromGitHub {
    owner = "lightningnetwork";
    repo = "lnd";
    rev = "v${version}";
    hash = "sha256-131ngxxj2q0wr0lipd1n1s8mzj86r8z830g4rmb7822dzvaa8nnv";
  };

  vendorHash = "sha256-1ismmnly60b3d0zyk7qpdbbk6zwc2jr8q5vlj1m6lxg9d28iyg6b";

  subPackages = [ "cmd/lncli" "cmd/lnd" ];

  inherit tags;

  meta = with lib; {
    description = "Lightning Network Daemon";
    homepage = "https://github.com/lightningnetwork/lnd";
    license = licenses.mit;
    maintainers = with maintainers; [ cypherpunk2140 prusnak ];
  };
}
```
