From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [23.11] ollama: 0.1.7 -> 0.1.27
Date: Tue, 05 Mar 2024 04:05:36 +0000
Message-ID: <293404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293404
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Backport the newer version of ollama and the ollama service from unstable to stable. It appears that the new version is backward compatible, though I'm not positive.
Backports from pull requests #277442, #282339, #289108, #290363, #291748, and #292171.

### Ollama's Release Notes: _click to expand_
### What's Changed

#### release [0.1.8](https://github.com/ollama/ollama/releases/tag/v0.1.8)
- Ollama will now honour large context sizes on models such as `codellama` and `mistrallite`
- Fixed issue where repeated characters would be output on long contexts
- `ollama push` is now much faster. 7B models will push up to ~100MB/s and large models (70B+) up to 1GB/s if network speeds permit

#### release [0.1.9](https://github.com/ollama/ollama/releases/tag/v0.1.9)
- [JSON mode](https://github.com/jmorganca/ollama/blob/main/docs/api.md#json-mode): instruct models to always return valid JSON when calling `/api/generate` by setting the `format` parameter to `json`
- Raw mode: bypass any templating done by Ollama by passing `{"raw": true}` to `/api/generate`
- Better error descriptions when downloading and uploading models with `ollama pull` and `ollama push`
- Fixed issue where Linux installer would encounter an error when running as the `root` user
- Improved progress bar design when running `ollama pull` and `ollama push`
- Fixed issue where running on a machine with less than 2GB of VRAM would be slow

#### release [0.1.10](https://github.com/ollama/ollama/releases/tag/v0.1.10)
- JSON mode can now be used with `ollama run`:
  - Pass `--format json` flag or
  - Use `/set format json` to change the current chat session to use JSON mode
- Prompts can now be passed in via standard input to `ollama run`. For example: `head -30 README.md | ollama run codellama "how do I install Ollama on Linux?"`
- `ollama create` now works with `OLLAMA_HOST` to build models using `Ollama run`ning on a remote machine
- Fixed crashes on Intel Macs
- Fixed issue where `ollama pull` progress would reverse when re-trying a failed connection
- Fixed issue where `ollama show --modelfile` would show an incorrect `FROM` command
- Fixed issue where word wrap wouldn't work when piping in data to `ollama run` via standard input
- Fix permission denied issues when running `ollama create` on Linux
- Added FAQ [entry](https://github.com/jmorganca/ollama/blob/main/docs/faq.md) for proxy support on Linux
- Fixed installer error on Debian 12
- Fixed issue where `ollama push` would result in a 405 error
- `ollama push` will now return a better error when trying to push to a namespace the current user does not have access to

#### release [0.1.11](https://github.com/ollama/ollama/releases/tag/v0.1.11)
- Improved progress bar design
- Fixed issue where `ollama create` would error with `invalid cross-device link`
- Fixed issue where `ollama run` Ollama would exit with an error on macOS Big Sur and Monterey
- `q5_0` and `q5_1` models will now use GPU
- Fixed several `max retries exceeded` errors when running `ollama pull` or `ollama push`
- Fixed issue where `ollama create` would result in a "file not found" error `FROM` referred to local file
- Fixed issue where resizing the terminal while running `ollama pull` would cause repeated progress bar messages
- Minor performance improvements on Intel Macs
- Improved error messages on Linux when using Nvidia GPUs

#### release [0.1.12](https://github.com/ollama/ollama/releases/tag/v0.1.12)
- Improved multi-line prompts (starting & ending with `"""`) and pasting functionality in `ollama run`
- Option (or alt) + backspace will now delete words in `ollama run`
- Fixed issue where older Intel Macs would receive an error when trying to run a model
- Fixed issues with YaRN models output and performance

#### release [0.1.13](https://github.com/ollama/ollama/releases/tag/v0.1.13)
- Improved progress bar when running `ollama pull` with a simpler design that displays a more consistent download speed and remaining time
- The system prompt can now be set in `ollama run` using `/set system <system prompt>`.
- Parameters can now be set in `ollama run` using `/set <parameter> <value>`. Examples:
  - Set the context size to 16K: `/set parameter num_ctx 16384`
  - Set the temperature to 1: `/set parameter temperature 1`
  - Set the seed: `/set parameter seed 1048`
- Fixed issue where Linux installer script would encounter an error when installing on Red Hat Enterprise Linux with an Nvidia GPU

#### release [0.1.14](https://github.com/ollama/ollama/releases/tag/v0.1.14)
- New Chat API for sending a history of messages
  ``` sh
  curl http://localhost:11434/api/chat -d '{
    "model": "mistral",
    "messages": [
      { "role": "system", "content": "You are a helpful assistant that answers concisely." },
      { "role": "user", "content": "why is the sky blue?" }
    ]
  }'
  ```
- Linewrap now works when resizing the terminal with `ollama run`
- Fixed an issue where ctrl+z would not suspend `ollama run` as expected
- Fixed an issue where requests to `/api/generate` would not work when waiting for another request to finish
- Fixed an issue where extra whitespace after a `FROM` command would cause an error
- Ollama will now warn you if there's a version mismatch when connecting remotely with `OLLAMA_HOST`
- New `/api/version` API for checking Ollama's version

#### release [0.1.15](https://github.com/ollama/ollama/releases/tag/v0.1.15)
- add support for multimodal models that can read image files

#### release [0.1.16](https://github.com/ollama/ollama/releases/tag/v0.1.16)
- Add support Mixtral and other models based on its Mixture of Experts (MoE) architecture
- Fixed issue where `load_duration` was not in the response for `/api/generate`

#### release [0.1.17](https://github.com/ollama/ollama/releases/tag/v0.1.17)
- Fixed issues where `message` objects in `/api/chat` would return `"images": null` in the response
- `/api/chat` now always returns a `message` object, even if `content` is an empty string

#### release [0.1.18](https://github.com/ollama/ollama/releases/tag/v0.1.18)
- Added `/? shortcuts` help command to `ollama run` to list keyboard shortcuts
- Improved performance when sending follow up messages in `ollama run` or via the API.
- Fixed issues where certain 7B models would error on GPUs with 4GB of memory or less
- Fixed issue where Llava model prompts couldn't start with a file path
- Fixed issue where model would not be correctly reloaded if options or parameters changed between requests
- Ollama will now automatically pull new models when running older ggml format models. If using custom ggml format models in a Modelfile, please [import GGUF](https://github.com/jmorganca/ollama/blob/main/docs/import.md) models instead.

#### release [0.1.19](https://github.com/ollama/ollama/releases/tag/v0.1.19)
- Fixed "out of memory" errors when running models such as llama2, mixtral or llama2:13b with limited GPU memory
- Fixed CUDA errors when running on older GPUs that aren't yet supported
- Increasing context size with num_ctx will now work (up to a model's supported context window).
- Larger models such as mixtral can now be run on Macs with less memory
- Fixed an issue where pressing up or down arrow keys would cause the wrong prompt to show in ollama run
- Fixed performance issues on Intel Macs
- Fixed an error that would occur with old Nvidia GPUs
- OLLAMA_ORIGINS now supports browser extension URLs
- Ollama will now offload more processing to the GPU where possible

#### release [0.1.20](https://github.com/ollama/ollama/releases/tag/v0.1.20)
- Fixed additional cases where Ollama would fail with `out of memory` CUDA errors
- Multi-GPU machines will now correctly allocate memory across all GPUs
- Fixed issue where Nvidia GPUs would not be detected by Ollama

#### release [0.1.21](https://github.com/ollama/ollama/releases/tag/v0.1.21)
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

#### release [0.1.22](https://github.com/ollama/ollama/releases/tag/v0.1.22)
- Fixed issue with Nvidia GPU detection that would cause Ollama to error instead of falling back to CPU
- Fixed issue where AMD integrated GPUs caused an error

#### release [0.1.23](https://github.com/ollama/ollama/releases/tag/v0.1.23)
- New keep_alive API parameter to control how long models stay loaded
- Image paths can now be provided to `ollama run` when running multimodal models
- Fixed issue where downloading models via `ollama pull` would slow down to 99%
- Fixed error when running Ollama with Nvidia GPUs and CPUs without AVX instructions
- Support for additional Nvidia GPUs (compute capability 5)
- Fixed issue where system prompt would be repeated in subsequent messages
- `ollama serve` will now print prompt when OLLAMA_DEBUG=1 is set
- Fixed issue where exceeding context size would cause erroneous responses in `ollama run` and the /api/chat API
- `ollama run` will now allow sending messages without images to multimodal models

#### release [0.1.24](https://github.com/ollama/ollama/releases/tag/v0.1.24)
- Fixed issue where requests to /api/chat would hang when providing empty user messages repeatedly
- Fixed issue on macOS where Ollama would return a missing library error after being open for a long period of time

#### release [0.1.25](https://github.com/ollama/ollama/releases/tag/v0.1.25)
- Ollama on Windows is now available in preview.
- Fixed an issue where requests would hang after being repeated several times
- Ollama will now correctly error when provided an unsupported image format
- Fixed issue where ollama serve wouldn't immediately quit when receiving a termination signal
- Fixed issues with prompt templating for the /api/chat endpoint, such as where Ollama would omit the second system prompt in a series of messages
- Fixed issue where providing an empty list of messages would return a non-empty response instead of loading the model
- Setting a negative keep_alive value (e.g. -1) will now correctly keep the model loaded indefinitely

#### release [0.1.26](https://github.com/ollama/ollama/releases/tag/v0.1.26)
- Support for bert and nomic-bert embedding models
- Fixed issue where system prompt and prompt template would not be updated when loading a new model
- Quotes will now be trimmed around the value of the OLLAMA_HOST on Windows
- Fixed duplicate button issue on the Windows taskbar menu.
- Fixed issue where system prompt would be be overriden when using the /api/chat endpoint
- Hardened AMD driver lookup logic
- Fixed issue where two versions of Ollama on Windows would run at the same time
- Fixed issue where memory would not be released after a model is unloaded with modern CUDA-enabled GPUs
- Fixed issue where AVX2 was required for GPU on Windows machines with GPUs
- Fixed issue where /bye or /exit would not work with trailing spaces or characters after them

#### release [0.1.27](https://github.com/ollama/ollama/releases/tag/v0.1.27)
- Performance improvements (up to 2x) when running [Gemma](https://ollama.com/library/gemma) models
- Fixed performance issues on Windows without GPU acceleration. Systems with AVX and AVX2 instruction sets should be 2-4x faster.
- Reduced likelihood of false positive Windows Defender alerts on Windows.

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
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/293404
base-commit: d073ef74d56480c6dd721d11e25159b7a75b2bf6
