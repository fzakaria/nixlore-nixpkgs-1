From: "mahoraga94" <mahoraga94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] added halsh shell
Date: Thu, 20 Mar 2025 09:01:31 +0000
Message-ID: <391517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391517
X-GitHub-Login: mahoraga94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = true`
- [x] Tested:
  - Built using `nix-build -A halsh`
  - Verified basic functionality of the shell (prompt, command splitting, alias and history support)
- [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---

## Summary of changes

- **New Package:** Added a new package, **halsh** (version 0.55), a custom minimal shell written in C.
- **Build Improvements:** Uses Clang with optimizations and links against `readline`, `ncurses`, `editline`, and `pthread`.
- **Configuration Parser:** Integrated a configuration parser for prompt and alias configuration via `.halshrc`.
- **Command Splitting:** Added support for splitting multiple commands separated by `&&` so that each subcommand is executed sequentially.
- **Environment Variable Expansion:** Modified the built-in `echo` command to expand environment variables only when the argument begins with a `$`.
- **Signal Handling:** Improved signal handling (e.g., Ctrl+C clears the current input using Readline functions).
- **Custom License:** The package includes a custom license (`LICENSE.md`) defined in the Nix expression.

## Why these changes are necessary

- **Lightweight & Customizable Shell:** The package provides a lightweight, customizable alternative shell that integrates modern features while remaining minimal.
- **Improved User Experience:** Command splitting, enhanced signal handling, and proper environment variable expansion enhance usability.
- **Community Benefit:** Publishing halsh in nixpkgs makes it easily installable by the community, contributing to the overall diversity of available shells.
- **Reproducible Builds:** Packaging with Nix ensures reproducible builds and straightforward installation across supported platforms.

---

Please review the changes and let me know if further modifications or clarifications are required.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391517
base-commit: 1f121efec1db6746b69915ca7a410861ff302c8e
