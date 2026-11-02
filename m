From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Mon, 02 Nov 2026 17:58:41 +0000
Message-ID: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102175841.bi5TXDc8kXzrN7VUEZkvYkp6QLNGC1_ViuIufV-plYg@z>

Closes #582297.

T3 Code downloads a headless browser whose FHS interpreter and shared-library lookup do not work on NixOS without nix-ld or manual patching. Use nixpkgs' source-built `chromium` package instead. The browser gets nixpkgs security updates independently of T3 Code releases, without another pinned browser build or maintenance role.

`t3code-unwrapped` does not depend on a browser. On Linux it reads two variables at runtime, and keeps the upstream lookup when they are not set:

- `T3CODE_BROWSER_PATH`: the browser for previews, HTML rendering, the server-side in-app browser, and the `t3 browser setup` diagnostics. Setup no longer diagnoses stale cached downloads.
- `T3CODE_BROWSER_APPARMOR_PATH`: the canonical executable for the AppArmor profile. The profile name and filename include its store directory, so an upstream cache-only profile or a profile for another store path cannot make setup skip registration. Older profiles stay available to other installations. No broad store-path wildcard is used.

The `t3code` wrapper sets both from the `browser` argument: `chromium` on x86_64-linux and aarch64-linux, `null` elsewhere. To use a different browser, or none (`browser = null`), only the wrapper is rebuilt. `passthru.browser` and `passthru.tests.browser` are on the wrapped package. Darwin and other Linux systems keep the upstream lookup and do not evaluate Chromium.

Validation on x86_64-linux, rebased on master (T3 Code 0.1.8, Chromium 159.0.8154.58):

- `nix-build -A t3code -A t3code.tests.browser --no-out-link` passes with sandboxing enabled. The VM test runs the wrapped package without nix-ld. It checks setup with an empty cache, setup with a stale downloaded browser that must not execute, and rendering plus a screenshot as a normal user with Chrome's sandbox enabled.
- The built server bundle contains the runtime lookups, and the `t3` wrapper sets both variables.
- `t3code` evaluates on x86_64-linux, aarch64-linux, and aarch64-darwin; `browser = null` removes the browser and its test. No ARM or Darwin build, desktop UI test, or Ubuntu restricted-userns test is claimed.
- On top of #555814, this applies with one trivial conflict. `t3code-desktop` then only needs to forward `browser` to `t3code-cli`, and both its wrappers get the variables (evaluation only).
- Earlier revisions also passed a T3 Code compatibility probe (screenshot, layout measurement, Playwright incognito and persistent contexts) and an AppArmor-enabled VM that confirmed the profile attachment.
- `nixfmt --check` and `git diff --check` pass.

Code, tests, commit messages, and description were assisted by Codex (gpt-6.1-sol) and Claude Code (claude-opus-5-5).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582335
base-commit: 3c1d1633525e7bb4197f54afde28ccc747d1f8fb
