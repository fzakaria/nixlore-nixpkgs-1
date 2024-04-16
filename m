From: "5hanth" <5hanth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: surrealdb-migrations
Date: Tue, 16 Apr 2024 12:46:19 +0000
Message-ID: <304543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304543
X-GitHub-Login: 5hanth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *surrealdb-migrations* on `nixpkgs-unstable`

### Build log

```
   >   = note: ld: framework not found SystemConfiguration
       >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `surrealdb-migrations` (bin "surrealdb-migrations") due to 1 previous error
       For full logs, run 'nix-store -l /nix/store/6k6awda85gy6z3b29314aj0bzn54khwy-surrealdb-migrations-1.1.0.drv'.
```

### Additional context

`flake.nix`
```
{
  inputs = {
    naersk.url = "github:nix-community/naersk/master";
    nixpkgs = { url = "github:NixOS/nixpkgs/nixpkgs-unstable";
                };
    utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, utils, naersk }:
    utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; config.allowUnfree = true; };
        naersk-lib = pkgs.callPackage naersk { };
      in
      {
        defaultPackage = naersk-lib.buildPackage ./.;
        devShell = with pkgs; mkShell {
          buildInputs = [ llvmPackages.lld iconv cargo rustc rustfmt pre-commit trunk cargo-generate rustPackages.clippy surrealdb  surrealdb-migrations ] ++  [darwin.apple_sdk.frameworks.SystemConfiguration
           darwin.apple_sdk.frameworks.Security
           darwin.apple_sdk.frameworks.System
            ];
          RUST_SRC_PATH = rustPlatform.rustLibSrc;
          shellHook = ''
export NIX_LDFLAGS="-F${pkgs.darwin.apple_sdk.frameworks.System}/Library/Frameworks -framework SystemConfiguration $NIX_LDFLAGS"

            export RUSTFLAGS="-C linker=lld"
          '';
        };
      }
    );
}
```

### Metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304543
