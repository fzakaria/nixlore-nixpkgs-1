From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: facebook/pyrefly
Date: Sat, 31 May 2025 21:28:15 +0000
Message-ID: <412559.c2925759118@nixpkgs.nixlore.dev>
In-Reply-To: <412559@nixpkgs.nixlore.dev>
References: <412559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412559#issuecomment-2925759118
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@3noch Isn't `${repo}/pyrefly` the root? It's supposed to only build what's inside that directory, not the repository (which builds WASM and some other stuff too). Not sure how to specify that in Nix (I'm guessing `cargoRoot` isn't enough?)

I will try with `Cargo.lock` in repo root, and using the nightly version. Thanks.

---

### Update

Tried that and still getting an error about the git dependency in cargo failing to download because there's no internet during build:

current code: https://github.com/cybardev/nix-channel/blob/3ca767a4d/pkgs/pyrefly/package.nix

`error.txt`
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hdwyx26pi61g77cg9r60gznc39gyrbz0-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/yarn.lock"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing maturinBuildHook
/private/tmp/nix-build-pyrefly-0.17.1.drv-0/source/pyrefly /private/tmp/nix-build-pyrefly-0.17.1.drv-0/source
maturinBuildHook flags: --jobs=8 --offline --target aarch64-apple-darwin --manylinux off --strip --release --out /private/tmp/nix-build-pyrefly-0.17.1.drv-0/source/dist --interpreter python3.12
[1m[31merror[0m[1m:[0m failed to get `ruff_python_ast` as a dependency of package `pyrefly v0.17.1 (/private/tmp/nix-build-pyrefly-0.17.1.drv-0/source/pyrefly)`

Caused by:
  failed to load source for dependency `ruff_python_ast`

Caused by:
  Unable to update https://github.com/astral-sh/ruff/?rev=3acf4e716d5d1fb9bd1316dc268deb6824a300c8#3acf4e71

Caused by:
  can't checkout from 'https://github.com/astral-sh/ruff/': you are in the offline mode (--offline)
💥 maturin failed
  Caused by: Cargo metadata failed. Does your crate compile with `cargo build`?
  Caused by: `cargo metadata` exited with an error: 
```
I saw this: https://ryantm.github.io/nixpkgs/languages-frameworks/rust/#vendoring-of-dependencies
And thought specifying `outputHashes` in `rustPlatform.importCargoLock` would solve it. What am I missing?
