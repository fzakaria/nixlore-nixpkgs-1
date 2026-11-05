From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] skippy-tools: init at 0.80.13
Date: Thu, 05 Nov 2026 10:37:08 +0000
Message-ID: <583562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583562
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105103708.Nk5ePvAFNBJOA5TLowGr4J_ItsCmzdM9NkBZEeLWh0w@z>

Adds `skippy-tools` providing four standalone tools (`skippy-package-builder`, `skippy-quantize`, `llama-spec-bench`, and `skippy-correctness`), linked against the Nix-built runtime and depending on #581182.

Under the hood, a patch adjusts the tools' `target/` paths to address the problem described in Mesh-LLM/mesh-llm#3025 (upstream fix pending in Mesh-LLM/mesh-llm#3134). This PR also updates `mesh-llm` to drop testing `skippy-package-builder` (matching upstream `just/ci.just`), while `skippy-tools` runs all 117 tests with the previous test skip removed.

Built and tested on `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin` via GitHub Actions:
- Packages: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44596972871
- Model test: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44596978989
- Previously skipped test (now passing): https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44620539661
- `mesh-llm` runs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44620788048, https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44621813249, and https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44621818478

Written with assistance from Antigravity (gemini-2.5-pro, Gemini 4 Carbon) and Claude Code (claude-opus-5-5); reviewed, understood, and tested, with `Assisted-by:` trailers on commits.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583562
base-commit: e982b1a06c32d27c34f74d5c90bcb1d687fa91a4
