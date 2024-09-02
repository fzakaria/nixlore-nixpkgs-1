From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lmstudio: 0.3.1 -> 0.3.2
Date: Mon, 02 Sep 2024 06:12:40 +0000
Message-ID: <338943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338943
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

[LM Studio 0.3.2 Release Notes](https://lmstudio.ai/blog/lmstudio-v0.3.2)

### What's new in 0.3.2

* New: Ability to pin models to the top is back!
  * Right-click on a model in My Models and select "Pin to top" to pin it to the top of the list.
*Chat migration dialog now appears in the chat side bar.
  * You can migrate your chats from pre-0.3.0 versions from there.
  * As of v0.3.1, system prompts now migrated as well.
    * Your old chats are NOT deleted.
* Don't show a badge with a number on the downloads button if there are no downloads
* Added a button to collapse the FAQ sidebar in the Discover tab
* Reduced default context size from 8K to 4K tokens to alleviate Out of Memory issues
  * You can still configure any context size you want in the model load settings
* Added a warning next to the Flash Attention in model load settings
  * Flash Attention is experimental and may not be suitable for all models
* Updated the bundled llama.cpp engine to 3246fe84d78c8ccccd4291132809236ef477e9ea (Aug 27)

### Bug Fixes

* Bug fix: My Models model size aggregation was incorrect when you had multi-part model files
* Bug fix: (Linux) RAG would fail due to missing bundled embedding model (fixed)
* Bug fix: Flash Attention - KV cache quantization is back to FP16 by default
  * In 0.3.0, the K and V were both set to Q8, which introduced large latencies in some cases
    * You might notice an increase in memory consumption when FA is ON compared with 0.3.1, but on par with 0.2.31
* Bug fix: On some setups app would hang at start up (fix + mitigation)
* Bug fix: Fixed an issue where the downloads panel was dragged over the app top bar
* Bug fix: Fixed typos in built-in code snippets (server tab)

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/338943
base-commit: abd37c51b2299cf20aba33d1d81d51c78c9a08f6
