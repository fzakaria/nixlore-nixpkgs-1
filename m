From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/55] llm: re-add `withPlugins`, add many plugins, 0.25 -> 0.26
Date: Tue, 27 May 2025 16:26:58 +0000
Message-ID: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Motivation

`llm` version 0.26 is out, with [tool support](https://simonwillison.net/2025/May/27/llm-tools/). It's a huge step forward.

I'd like to make `nixpkgs` the easiest and best way to get `llm`, Simon Willison's excellent command-line tool to integrate large language models into a terminal-based workflow.

Since the core architecture of `llm` is plugin-based, that means making it super easy to add and remove plugins, with good documentation in context about how to do so.

Here's what `llm install` says now.
Error: Install command has been disabled for Nix. To install extra `llm` plugins, use the `llm.withPlugins` function.

Example:
```nix
llm.withPlugins {
  # LLM access to models by Anthropic, including the Claude series <https://github.com/simonw/llm-anthropic>
  llm-anthropic = true;

  # Use LLM to generate and execute commands in your shell <https://github.com/simonw/llm-cmd>
  llm-cmd = true;

  # Access the Cohere Command R family of models <https://github.com/simonw/llm-command-r>
  llm-command-r = true;

  # LLM plugin providing access to Deepseek models. <https://github.com/abrasumente233/llm-deepseek>
  llm-deepseek = true;

  # Ask questions of LLM documentation using LLM <https://github.com/simonw/llm-docs>
  llm-docs = true;

  # Debug plugin for LLM <https://github.com/simonw/llm-echo>
  llm-echo = true;

  # Load GitHub repository contents as LLM fragments <https://github.com/simonw/llm-fragments-github>
  llm-fragments-github = true;

  # LLM fragments plugin for PyPI packages metadata <https://github.com/samueldg/llm-fragments-pypi>
  llm-fragments-pypi = true;

  # Run URLs through the Jina Reader API <https://github.com/simonw/llm-fragments-reader>
  llm-fragments-reader = true;

  # LLM fragment loader for Python symbols <https://github.com/simonw/llm-fragments-symbex>
  llm-fragments-symbex = true;

  # LLM plugin to access Google's Gemini family of models <https://github.com/simonw/llm-gemini>
  llm-gemini = true;

  # Run models distributed as GGUF files using LLM <https://github.com/simonw/llm-gguf>
  llm-gguf = true;

  # AI-powered Git commands for the LLM CLI tool <https://github.com/OttoAllmendinger/llm-git>
  llm-git = true;

  # LLM plugin providing access to Grok models using the xAI API <https://github.com/Hiepler/llm-grok>
  llm-grok = true;

  # LLM plugin providing access to Groqcloud models. <https://github.com/angerman/llm-groq>
  llm-groq = true;

  # LLM plugin for pulling content from Hacker News <https://github.com/simonw/llm-hacker-news>
  llm-hacker-news = true;

  # Write and execute jq programs with the help of LLM <https://github.com/simonw/llm-jq>
  llm-jq = true;

  # LLM plugin providing access to Mistral models using the Mistral API <Interact with llama-server models>
  llm-llama-server = true;

  # LLM plugin providing access to Mistral models using the Mistral API <https://github.com/simonw/llm-mistral>
  llm-mistral = true;

  # LLM plugin providing access to Ollama models using HTTP API <https://github.com/taketwo/llm-ollama>
  llm-ollama = true;

  # OpenAI plugin for LLM <https://github.com/simonw/llm-openai-plugin>
  llm-openai-plugin = true;

  # LLM plugin for models hosted by OpenRouter <https://github.com/simonw/llm-openrouter>
  llm-openrouter = true;

  # LLM fragment plugin to load a PDF as a sequence of images <https://github.com/simonw/llm-pdf-to-images>
  llm-pdf-to-images = true;

  # LLM plugin for embeddings using sentence-transformers <https://github.com/simonw/llm-sentence-transformers>
  llm-sentence-transformers = true;

  # Load LLM templates from Fabric <https://github.com/simonw/llm-templates-fabric>
  llm-templates-fabric = true;

  # Load LLM templates from GitHub repositories <https://github.com/simonw/llm-templates-github>
  llm-templates-github = true;

  # Expose Datasette instances to LLM as a tool <https://github.com/simonw/llm-tools-datasette>
  llm-tools-datasette = true;

  # JavaScript execution as a tool for LLM <https://github.com/simonw/llm-tools-quickjs>
  llm-tools-quickjs = true;

  # Make simple_eval available as an LLM tool <https://github.com/simonw/llm-tools-simpleeval>
  llm-tools-simpleeval = true;

  # LLM tools for running queries against SQLite <https://github.com/simonw/llm-tools-sqlite>
  llm-tools-sqlite = true;

  # LLM plugin to access models available via the Venice API <https://github.com/ar-jan/llm-venice>
  llm-venice = true;

  # LLM plugin to turn a video into individual frames <https://github.com/simonw/llm-video-frames>
  llm-video-frames = true;
}
```
`

It also means having up-to-date versions of all Simon's many plugins, so that the LLM ecosystem is fully represented.

To that end, this PR exists.

- [x] Move the `llm` top-level derivation to `pkgs/by-name`.
  - [x] Introduce an overriding scheme that lets `llm.override { enable-llm-anthropic = true; }` to work.
- [x] Update or confirm most recent all existing LLM plugins
  - [x] `llm-anthropic` updated to 0.17
  - [x] `llm-cmd` confirmed most recent
  - [x] `llm-gemini` updated to 0.21
  - [x] `llm-gguf` confirmed most recent
  - [x] `llm-jq` confirmed most recent
  - [x] `llm-ollama` updated to 0.11
  - [x] `llm-openai-plugin` confirmed most recent
- [x] Add remaining remote LLM plugins from the [official plugins directory](https://llm.datasette.io/en/stable/plugins/directory.html).
  - [x] `llm-llama-server`: init at 0.2
  - [x] `llm-mistral` init at 0.14 (well, init at 0.12 and update)
  - [x] `llm-command-r` init at 0.3.1
  - [x] `llm-grok` init at 1.0.1 (this is https://x.ai/)
  - [x] `llm-groq` init at 0.8 (this is https://groq.com/)
  - [x] `llm-openrouter` init at 0.4.1
  - [x] `llm-deepseek` init at 0.1.6
  - [x] `llm-venice` init at 0.7.0
- [x] Add the [tools](https://llm.datasette.io/en/stable/plugins/directory.html#tools) plugins
  - [x] `llm-tools-simpleeval` init at 0.1.1
  - [x] `llm-tools-quickjs` init at 0.1
    - [x] `quickjs` init at 1.19.4 as a result
  - [x] `llm-tools-sqlite` init at 0.1
  - [x] `llm-tools-datasette` init at 0.1
- [x] Add the [fragment](https://llm.datasette.io/en/stable/fragments.html) and [template](https://llm.datasette.io/en/stable/templates.html) plugins.
  - [x] `llm-video-frames` init at 0.1
  - [x] `llm-templates-github` init at 0.1
  - [x] `llm-templates-fabric` init at 0.2
  - [x] `llm-hacker-news` init at 0.1.1
  - [x] `llm-fragments-github` init at 0.3 (this one is _really_ useful)
  - [x] `llm-fragments-pypi` init at 0.1.1
  - [x] `llm-fragments-reader` init at 0.1
  - [x] `llm-fragments-symbex` init at 0.1
    - [x] `icudiff` init at 2.0.7
    - [x] `pytest-icudiff` init at 0.5-unstable-2024-09-04
    - [x] `symbex` init at 2.0
  - [x] `llm-docs` init at 0.2.1
- [x] `llm-sentence-transformers` init at 0.3.2
- [x] `files-to-prompt` init at 0.6
- [x] `llm-git` init at 0.2.2
- [x] `llm-pdf-to-images` init at 0.1
  - [x] Temporarily include https://github.com/NixOS/nixpkgs/pull/412508 to allow this to work
- [x] Make common all the tests for the plugins (they were mostly copy-and-pasted)
- [x] Re-introduce `withPlugins` (removed in https://github.com/NixOS/nixpkgs/pull/340510) as the official "directory" in Nixpkgs to all these plugins.
- [x] Update the `llm install` and `llm uninstall` text to reflect the names and descriptions from the plugins.
- [x] Added myself as a maintainer of the package

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411459
base-commit: a6f4ca139bfc54ba4899c63904dc385ee765affa
