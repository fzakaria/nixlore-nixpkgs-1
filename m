From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buzz-app: init at 1.0.17
Date: Fri, 23 Oct 2026 15:27:59 +0000
Message-ID: <577918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577918
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023152759.r6cyenGH9_exfWfqIE5HtwTROMQX3UoNHIeFF4kNk7Y@z>

Adds `buzz-app` `1.0.6` built from source (`block/buzz-app` `v1.0.6`), shipping `Buzz` and `buzzodz`. Standalone on `master` now that #571722 (`mesh-llm` / `skippy-native-runtime` `0.80.0`) is merged. The relay and NixOS module are separate in #574877.

Instead of downloading prebuilt binaries or doing extra git builds, `buzz-app` reuses nixpkgs' `goose-cli` (`1.55.0`, upstream bundles `1.60.1`, upstream: block/buzz-app#1781) and `buzz-cli` (`0.5.28`, upstream: block/buzz-app#2376). That pulls full `goose-cli` into the closure and tracks nixpkgs' Goose version.

Packaging notes:
- Shares `skippy-native-runtime` `0.80.0` with `mesh-llm` (Metal on macOS; CPU by default on Linux, CUDA/ROCm via `config`, or Vulkan via override). Includes a versions-only patch because `v1.0.6` still pins `0.79.0` (upstream: block/buzz-app#4209).
- On Linux, patched out runtime writes into `~/.local` for `buzz://` and `~/.local/bin/buzz` (context: block/buzz-app#3386). The `.desktop` entry handles `buzz://` with `Exec=Buzz %u` (`%u` workaround for `cargo-tauri` `2.12.6`, upstream: tauri-apps/tauri#15929), and users can install `buzz-cli` directly.
- Updater is not compiled in, and I skip 12 tests on Linux / 34 on macOS for release-profile assertions and sandbox gaps (all commented in `package.nix`).

Tested on `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`:
- `nixpkgs-review` (1 built each): https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44974522143
- 3-platform build + tests + `installCheckPhase`: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44965667971
- MeshLLM `0.80.0` cross-node check (`115 passed; 0 failed; 1 ignored`): https://github.com/kleinbem/mesh-llm-ci/actions/runs/44960672762, plus locally on `x86_64-linux` with Vulkan (`55 tok/s`, `503` in `15.8s`).
- Smoke-tested `Buzz` and `buzzodz` on `x86_64-linux` (agent chat, `buzz://` deep link, `buzzodz plugin list`, no `/nix/store` links in `~/.local/bin/buzz` or `mimeapps.list`) and checked eval across all 12 platform/backend combos.

Packaging assisted by Claude Code (claude-fable-5-2, claude-opus-5-5), reviewed and tested by me; PR text written by me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577918
base-commit: e353c1182a03116ab466431d643f0b197fb34e94
