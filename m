From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] qt5.qtModule: enable strictDeps
Date: Sat, 12 Dec 2026 00:14:33 +0000
Message-ID: <601094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601094
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt 5 counterpart of #582716: enable `strictDeps` for every Qt 5 module in `qt5.qtModule`, and fix the modules that need more than that.

- qtgraphicaleffects, qtquickcontrols, qtquickcontrols2, qtvirtualkeyboard: add qtdeclarative to `nativeBuildInputs` for `qmlcachegen`.
- qtspeech: propagate qtbase, as the other modules do.
- qttools: set `LLVM_INSTALL_DIR` to the libllvm dev output, so qdoc finds `llvm-config` without `PATH`.

Depends on #601093 (the first two commits), which makes qmake see Qt modules in `buildInputs` with `strictDeps`.

Rebuilds all Qt 5 packages.

Testing: the Qt 5 modules built through `qtModule` (37 per platform) were built with these commits and the Qt 5 `qmakePathHook` line of #601093 on 478c8314389e, and compared with the lax build from the binary cache ([run 47480378278](https://github.com/yzhou216/runner-sandbox/actions/runs/47480378278)):

- x86_64-linux and aarch64-linux: 35 identical.  qtspeech gains qtbase-dev in `nix-support/propagated-build-inputs`.  qtsystems loses the qtwayland, qtdeclarative, qtquickcontrols and qtsvg paths of the `servicefw` wrapper without the `qt5.wrapQtAppsHook` commit of #601093; with it, qtsystems is identical on all three platforms ([run 48153507010](https://github.com/yzhou216/runner-sandbox/actions/runs/48153507010)).
- aarch64-darwin: 36 identical; qtspeech as above.

Qt 5 applications built on the same tree are listed in #601093.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601094
base-commit: 991cc0e6708391db036dc78bf4e90c86a900bf38
