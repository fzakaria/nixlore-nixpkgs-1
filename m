From: "apoelstra" <apoelstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Change to cargo-auditable seems to break rust overlay
Date: Wed, 05 Jun 2024 01:58:05 +0000
Message-ID: <317323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317323
X-GitHub-Login: apoelstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly I am just using rust overlays wrong, but consider the following nixfile which simply overlays rustc 1.56.1 and tries to build cargo:

```nix
let 
  pkgsSrc = fetchGit {
    url = "https://github.com/NixOS/nixpkgs/";
    rev = "e594a0fc14f457b554dce4c7bf8a8174f495a389"; # offending commit
#    rev = "4f3a074422623781034daf8b1a966ee556587539"; # immediately preceding commit; works with this commit
    ref = "nixos-23.11";
  };
  overlaidPkgs = import pkgsSrc {
    overlays = [
      (import (fetchTarball "https://github.com/oxalica/rust-overlay/archive/master.tar.gz"))
    ];
  };
  nixpkgs = import pkgsSrc {
    overlays = [ (self: super: {
      rustc = overlaidPkgs.rust-bin.fromRustupToolchain { channel = "1.56.1"; };
    }) ];
  };
in 
  {}: nixpkgs.cargo
```

This worked for me up to commit https://github.com/NixOS/nixpkgs/commit/e594a0fc14f457b554dce4c7bf8a8174f495a389 which is a simple change that simply changes `cargo-auditable` from taking rustc directly to taking rustc through buildPackages. After this, cargo-auditable fails to build with

```
process didn't exit successfully: `rustc - --crate-name ___ --print=file-names --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=split-debuginfo --print=crate-name --print=cfg` (exit status: 1)
```

which I do not really know how to interpret, but my guess is that cargo-auditable is being built by a newer rustc than the cargo it is supposed to be a part of. I tried tweaking my overlay line to add
```
      buildPackages = super.buildPackages // {
          rustc = overlaidPkgs.rust-bin.fromRustupToolchain { channel = "1.56.1"; };
      };  
```
but this did not seem to help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317323
