From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Thu, 15 Feb 2024 17:47:40 +0000
Message-ID: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update ollama from version `0.1.17` to version `0.1.24`.

I'm new to nixpkgs, so review carefully to ensure that I didn't accidentally do something wrong.

Resolves #280030

### A collection of ollama's release notes

The new version appears backward compatible, but I'm not entirely sure.
_Click to expand details._

### _ollama release [v0.1.18](https://github.com/ollama/ollama/releases/tag/v0.1.18)_
## What's Changed

- Added `/? shortcuts` help command to `ollama run` to list keyboard shortcuts
- Improved performance when sending follow up messages in `ollama run` or via the API.
- Fixed issues where certain 7B models would error on GPUs with 4GB of memory or less
- Fixed issue where Llava model prompts couldn't start with a file path
- Fixed issue where model would not be correctly reloaded if options or parameters changed between requests
- Ollama will now automatically pull new models when running older ggml format models. If using custom ggml format models in a Modelfile, please [import GGUF](https://github.com/jmorganca/ollama/blob/main/docs/import.md) models instead.

### _ollama release [v0.1.19](https://github.com/ollama/ollama/releases/tag/v0.1.19)_
## What's Changed

- Fixed "out of memory" errors when running models such as llama2, mixtral or llama2:13b with limited GPU memory
- Fixed CUDA errors when running on older GPUs that aren't yet supported
- Increasing context size with num_ctx will now work (up to a model's supported context window).
- Larger models such as mixtral can now be run on Macs with less memory
- Fixed an issue where pressing up or down arrow keys would cause the wrong prompt to show in ollama run
- Fixed performance issues on Intel Macs
- Fixed an error that would occur with old Nvidia GPUs
- OLLAMA_ORIGINS now supports browser extension URLs
- Ollama will now offload more processing to the GPU where possible

### _ollama release [v0.1.20](https://github.com/ollama/ollama/releases/tag/v0.1.20)_
## What's Changed

- Fixed additional cases where Ollama would fail with `out of memory` CUDA errors
- Multi-GPU machines will now correctly allocate memory across all GPUs
- Fixed issue where Nvidia GPUs would not be detected by Ollama

### _ollama release [v0.1.21](https://github.com/ollama/ollama/releases/tag/v0.1.21)_
## What's Changed

- Models can now be saved and loaded with `/save <model>` and `/load <model>` when using `ollama run`. This will save or load conversations and any model changes with `/set parameter`, `/set system` and more as a new model with the provided name.
- Support for a much broader set of CPUs, including CPUs without AVX instruction set support
- If a GPU detection error is hit when attempting to run a model, Ollama will fallback to CPU
- Fixed issue where generating responses with the same prompt would hang after around 20 requests
- New MESSAGE Modelfile command to set the conversation history when building a model
- Ollama will now use AVX2 for faster performance if available
- Improved detection of Nvidia GPUs, especially in WSL
- Fixed issue where models with LoRA layers may not load
- Fixed incorrect error that would occur when retrying network connections in `ollama pull` and `ollama push`
- Fixed issue where `/show parameter` would round decimal numbers
- Fixed issue where upon hitting the context window limit, requests would hang

### _ollama release [v0.1.22](https://github.com/ollama/ollama/releases/tag/v0.1.22)_
## What's Changed

- Fixed issue with Nvidia GPU detection that would cause Ollama to error instead of falling back to CPU
- Fixed issue where AMD integrated GPUs caused an error

### _ollama release [v0.1.23](https://github.com/ollama/ollama/releases/tag/v0.1.23)_
## What's Changed

- New keep_alive API parameter to control how long models stay loaded
- Image paths can now be provided to `ollama run` when running multimodal models
- Fixed issue where downloading models via `ollama pull` would slow down to 99%
- Fixed error when running Ollama with Nvidia GPUs and CPUs without AVX instructions
- Support for additional Nvidia GPUs (compute capability 5)
- Fixed issue where system prompt would be repeated in subsequent messages
- `ollama serve` will now print prompt when OLLAMA_DEBUG=1 is set
- Fixed issue where exceeding context size would cause erroneous responses in `ollama run` and the /api/chat API
- `ollama run` will now allow sending messages without images to multimodal models

### _ollama release [v0.1.24](https://github.com/ollama/ollama/releases/tag/v0.1.24)_
## What's Changed

- Fixed issue where requests to /api/chat would hang when providing empty user messages repeatedly
- Fixed issue on macOS where Ollama would return a missing library error after being open for a long period of time

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - Personally tested that rocm works
  - Others have tested that cuda works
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
GitHub: https://github.com/NixOS/nixpkgs/pull/289108
base-commit: 5863c27340ba4de8f83e7e3c023b9599c3cb3c80
