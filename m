From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] python3Packages.langchain*: update 250508
Date: Thu, 08 May 2025 23:21:20 +0000
Message-ID: <405408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405408
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes: #405213 by r-ryantm (package for package replacement)

## Version bumps
1. python3Packages.langchain-core: 0.3.56 -> 0.3.59

changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-core%3D%3D0.3.59

diff: https://github.com/langchain-ai/langchain/compare/langchain-core%3D%3D0.3.56...langchain-core%3D%3D0.3.59

2. python3Packages.langchain-tests: 0.3.17 -> 0.3.19

Also replaced passthru.updateScript with the correct expression.

changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-tests%3D%3D0.3.19

diff: https://github.com/langchain-ai/langchain/compare/langchain-tests%3D%3D0.3.17...langchain-tests%3D%3D0.3.19

3. python3Packages.langchain-text-splitters: 0.3.7 -> 0.3.8

changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-text-splitters%3D%3D0.3.8

diff: https://github.com/langchain-ai/langchain/compare/langchain-text-splitters%3D%3D0.3.7...langchain-text-splitters%3D%3D0.3.8

4. python3Packages.langchain-openai: 0.3.12 -> 0.3.16

diff: https://github.com/langchain-ai/langchain/compare/langchain-openai%3D%3D0.3.12...langchain-openai%3D%3D0.3.16

5. python3Packages.langchain-ollama: 0.3.1 -> 0.3.2

changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-ollama%3D%3D0.3.2

diff: https://github.com/langchain-ai/langchain/compare/langchain-ollama%3D%3D0.3.1...langchain-ollama%3D%3D0.3.2

6. python3Packages.langchain-huggingface: 0.1.2 -> 0.2.0

changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-huggingface%3D%3D0.2.0

diff: https://github.com/langchain-ai/langchain/compare/langchain-huggingface%3D%3D0.1.2...langchain-huggingface%3D%3D0.2.0

7. python3Packages.langchain-chroma: 0.2.2 -> 0.2.3

changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-chroma%3D%3D0.2.3

diff: https://github.com/langchain-ai/langchain/compare/langchain-chroma%3D%3D0.2.2...langchain-chroma%3D%3D0.2.3

8. python3Packages.langchain: 0.3.24 -> 0.3.25

changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain%3D%3D0.3.25

diff: https://github.com/langchain-ai/langchain/compare/langchain%3D%3D0.3.24...langchain%3D%3D0.3.25

### Additional chaanges

Disabled `python3Packages.langchain.core` custom update script (`update.sh`). It's not quite doing what I want (getting each change in its own commit) and langchain has been making multiple changes that trigger derivations changes.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/405408
base-commit: 963bb20b2cb3591aa5f80772aa3e0fd21539830d
