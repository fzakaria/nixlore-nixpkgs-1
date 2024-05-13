From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sublime-music
Date: Mon, 13 May 2024 05:27:26 +0000
Message-ID: <311270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311270
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build .#sublime-music`

### Build log

```
$ nix build .#sublime-music -L
python3.11-dataclasses-json> Sourcing python-remove-tests-dir-hook
python3.11-dataclasses-json> Sourcing python-catch-conflicts-hook.sh
python3.11-dataclasses-json> Sourcing python-remove-bin-bytecode-hook.sh
python3.11-dataclasses-json> Sourcing pypa-build-hook
python3.11-dataclasses-json> Using pypaBuildPhase
python3.11-dataclasses-json> Sourcing python-runtime-deps-check-hook
python3.11-dataclasses-json> Using pythonRuntimeDepsCheckHook
python3.11-dataclasses-json> Sourcing pypa-install-hook
python3.11-dataclasses-json> Using pypaInstallPhase
python3.11-dataclasses-json> Sourcing python-imports-check-hook.sh
python3.11-dataclasses-json> Using pythonImportsCheckPhase
python3.11-dataclasses-json> Sourcing python-namespaces-hook
python3.11-dataclasses-json> Sourcing python-catch-conflicts-hook.sh
python3.11-dataclasses-json> Sourcing pytest-check-hook
python3.11-dataclasses-json> Using pytestCheckPhase
python3.11-dataclasses-json> Running phase: unpackPhase
python3.11-dataclasses-json> unpacking source archive /nix/store/p180jsmmjnlgv8zqi6mmhxx41538m5ah-source
python3.11-dataclasses-json> source root is source
python3.11-dataclasses-json> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_unsupported_generics.py
python3.11-dataclasses-json> Running phase: patchPhase
python3.11-dataclasses-json> substituteStream(): ERROR: pattern version\ =\ \"0.0.0\" doesn't match anything in file 'pyproject.toml'
python3.11-dataclasses-json> /nix/store/wq046wv3s3h4m2n9ak3j534di2pzra93-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/g6fkb002b46cm2ryad5s3qzlsasi55g9-python3.11-dataclasses-json-0.5.7.drv' failed with exit code 1;
       last 10 log lines:
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/p180jsmmjnlgv8zqi6mmhxx41538m5ah-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_unsupported_generics.py
       > Running phase: patchPhase
       > substituteStream(): ERROR: pattern version\ =\ \"0.0.0\" doesn't match anything in file 'pyproject.toml'
       > /nix/store/wq046wv3s3h4m2n9ak3j534di2pzra93-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/g6fkb002b46cm2ryad5s3qzlsasi55g9-python3.11-dataclasses-json-0.5.7.drv'.
error: 1 dependencies of derivation '/nix/store/hp9rlqszdfyj308998hiwhs331x9c1gr-sublime-music-0.12.0.drv' failed to build
```

### Additional context

I believe the build started failing after https://github.com/nixos/nixpkgs/commit/a33ea4bcfc512a83d62c3e2927152b1fe87ada90, because the old pinned version of dataclasses-json that sublime-music uses internally does not contain `version = "0.0.0"` in its pyproject.toml.

### Notify maintainers

@albakham @sumnerevans

### Metadata

I promise this is not relevant:

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/lzkyr36vq592l5dj589bw777vldfyp34-68k5lm9lhgnzq014njnqpnbm1khazw08-nixos-unstable-patched`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311270
