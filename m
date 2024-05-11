From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Oracle instant Client libraries
Date: Sat, 11 May 2024 15:13:23 +0000
Message-ID: <310876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310876
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I install oracle instant client I expected the /lib directory to contain [some libraries](https://docs.oracle.com/en/database/oracle/oracle-database/21/lacli/instant-client-shared-libraries.html), instead it's empty as shown in the screenshot section.

This makes it so that when I try to use the [oracle driver for rust](https://docs.rs/oracle/latest/oracle/) it fails with:
```
Error: DpiError(DbError { code: 0, offset: 0, message: "DPI-1047: Cannot locate a 64-bit Oracle Client library: \"libclntsh.so: cannot open shared object file: No such file or directory\". See https://oracle.github.io/odpi/doc/installation.html#linux for help", fn_name: "dpiContext_createWithParams", action: "load library" })
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Copy the following flake:
```nix
{
  inputs = {
    naersk.url = "github:nix-community/naersk/master";
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    utils,
    naersk,
  }:
    utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {
          inherit system;
          config = {allowUnfree = true;};
        };
        naersk-lib = pkgs.callPackage naersk {};
      in {
        defaultPackage = naersk-lib.buildPackage ./db_innit;
        devShell = with pkgs;
          mkShell {
            buildInputs = [
              cargo
              rustc
              rustfmt
              pre-commit
              rustPackages.clippy
            ];
            packages = [
              oracle-instantclient
            ];
            RUST_SRC_PATH = rustPlatform.rustLibSrc;
            # ORACLE_HOME = pkgs.oci-cli;
            # ORACLE_HOME = pkgs.oracle-instantclient;
            LD_LIBRARY_PATH = "${pkgs.oracle-instantclient}/lib";
          };
      }
    );
}
```
2. Create an example rust project and add the [oracle crate](https://docs.rs/oracle/latest/oracle/).
3. Try to connect to a sample DB with:
```rust
use oracle::Connection;

fn main() -> Result<(), Box<dyn Error>> {
    println!("Conectand a la DB...");
    let conn = Connection::connect(
        "admin",
        "12345678",
        "//dbHost:dbPort/dbService",
    )?;
    println!("Conexión obtenida!");
}
```
### Expected behavior
EDIT: added link in normally.

I expected the oracle instant client to have all libraries it offers when installed [_normally_](https://odpi-c.readthedocs.io/en/latest/user_guide/installation.html).

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/45268815/27566670-e955-4524-8970-72ecd3a97aa4)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@dylanmtaylor

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.87, NixOS, 23.11 (Tapir), 23.11.20240421.a5e4bbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310876
