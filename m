From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Sat, 20 Apr 2024 16:55:12 +0000
Message-ID: <305586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix: https://github.com/NixOS/nixpkgs/issues/232681

Status: working.

Working example with a local Ollama service (`nix run nixpkgs#ollama -- serve`):

1. Create the file `settings.yaml` from https://github.com/zylon-ai/private-gpt/blob/main/settings.yaml
2. Create the file `settings-local.yaml` from https://github.com/zylon-ai/private-gpt/blob/main/settings-local.yaml
3. Tweak the `settings-local.yaml` as such:
  ```yaml
  server:
    env_name: "local"
  
  data:
    local_data_folder: /tmp/local_data/private_gpt

  llm:
    mode: ollama
    tokenizer: ""
  
  embedding:
    mode: ollama
  
  ollama:
    llm_model: llama3
    embedding_model: nomic-embed-text
    api_base: http://localhost:11434
    embedding_api_base: http://localhost:11434
  
  vectorstore:
    database: qdrant
  
  qdrant:
    path: /tmp/local_data/private_gpt/qdrant
  ```
4. Run `private-gpt` as such:

  ```shell
  PGPT_PROFILES=local PGPT_SETTINGS_FOLDER=. ./result/bin/private-gpt
  ```
An issue has been opened upstream to fix the tests: https://github.com/zylon-ai/private-gpt/issues/1870

## Description of changes

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/305586
base-commit: 642ead7c2d2bc9aef6c916d560a50ace11b3aa45
