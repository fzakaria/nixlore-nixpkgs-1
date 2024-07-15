From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: provide debug symbols on darwin
Date: Mon, 15 Jul 2024 08:49:24 +0000
Message-ID: <327136.c2227993705@nixpkgs.nixlore.dev>
In-Reply-To: <327136@nixpkgs.nixlore.dev>
References: <327136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327136#issuecomment-2227993705
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may not be anything new/unexpected, but in case it helps:
```
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/sirio/.cache/nixpkgs-review/pr-327136/nixpkgs nixpkgs-overlays=/var/folders/x8/z7bw1b814j901l6lvgyk_0qm0000gn/T/tmp787mkru4 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
error:
       … while querying the derivation named 'caligula-0.4.7'

       … while calling the 'getAttr' builtin

         at /builtin/derivation.nix:19:19: (source not available)

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'caligula-0.4.7'
         whose name attribute is located at /Users/sirio/.cache/nixpkgs-review/pr-327136/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'RUSTFLAGS' of derivation 'caligula-0.4.7'

         at /Users/sirio/.cache/nixpkgs-review/pr-327136/nixpkgs/pkgs/build-support/rust/build-rust-package/default.nix:101:10:

          100| stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "cargoLock" ]) // {
          101|   inherit buildAndTestSubdir cargoDeps RUSTFLAGS;
             |          ^
          102|

       error: value is a string while a list was expected
https://github.com/NixOS/nixpkgs/pull/327136 failed to build: Failed to list packages: nix-env failed with exit code 1
```
