From: "FriederHannenheim" <FriederHannenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage: Build failure if package depends on package in git repo that uses workspace inheritance
Date: Sun, 11 May 2025 17:22:06 +0000
Message-ID: <406228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406228
X-GitHub-Login: FriederHannenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a rust project that depends on a avian2d from git. Avian2d uses workspace inheritance. The build fails with this:
```
$ nix log /nix/store/pj22dwyw1qdwj8pji7l50da27f82jii9-rust_workspace_inheritance_test.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/35q9f2b6agaigyb6bh4bdj8qbqdmwj24-lnhgywfk253xhi8ijkjvqh2b80bh2vvy-source
source root is lnhgywfk253xhi8ijkjvqh2b80bh2vvy-source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/lnhgywfk253xhi8ijkjvqh2b80bh2vvy-source/Cargo.lock and /build/rust_workspace_inheritance_test-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 12 --target x86_64-unknown-linux-gnu --offline --profile release
[1m[31merror[0m[1m:[0m failed to get `avian2d` as a dependency of package `rust_workspace_inheritance_test v0.1.0 (/build/lnhgywfk253xhi8ijkjvqh2b80bh2vvy-source)`

Caused by:
  failed to load source for dependency `avian2d`

Caused by:
  Unable to update https://github.com/Jondolf/avian.git#f0d5b86b

Caused by:
  failed to update replaced source https://github.com/Jondolf/avian.git#f0d5b86b

Caused by:
  failed to parse manifest at `/build/rust_workspace_inheritance_test-vendor/avian2d-0.2.0/Cargo.toml`

Caused by:
  error inheriting `lints` from workspace root manifest's `workspace.lints`

Caused by:
  failed to find a workspace root
```
Git repository with minimal failing example: https://codeberg.org/Frieder_Hannenheim/rust_workspace_inheritance_test

---
GitHub: https://github.com/NixOS/nixpkgs/issues/406228
