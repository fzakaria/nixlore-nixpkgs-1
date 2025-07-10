From: "erkingoksuu" <erkingoksuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Port mcpelauncher to macOS with Qt5 support
Date: Thu, 10 Jul 2025 18:39:20 +0000
Message-ID: <424123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424123
X-GitHub-Login: erkingoksuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

This commit adds complete macOS (Apple Silicon/M4) support for mcpelauncher by creating Qt5-based variants of both client and UI packages.

- Qt6 WebEngine has compilation issues on macOS
- Qt5 has better stability and compatibility on macOS
- Original Qt6 version had persistent QtWebEngine build failures
- Qt5 provides all required QML modules (QtQuick.Dialogs, etc.)

- `mcpelauncher-client-qt5` - Qt5 variant of the client
- `mcpelauncher-ui-qt5` - Qt5 variant of the UI

- Both Qt5 packages inherit version from `mcpelauncher-client-qt5`
- Prevents version mismatch issues between client and UI
- Ensures compatibility across all components

- Added `darwin.apple_sdk.frameworks.AppKit` for native macOS dialogs
- Added `darwin.apple_sdk.frameworks.Foundation` for system integration
- Configured `CMAKE_FRAMEWORK_PATH` for proper framework linking
- Set `NIX_LDFLAGS` and `LDFLAGS` for runtime framework resolution

- Disabled QtWebEngine completely on macOS (`BUILD_WEBVIEW=false`)
- Disabled all webview-related features (`ENABLE_WEBVIEW=false`)
- Added `CMAKE_PREFIX_PATH` for Qt5 discovery
- Configured proper OpenSSL paths for macOS

- `qt5.qtbase` - Core Qt5 functionality
- `qt5.qtsvg` - SVG support
- `qt5.qtquickcontrols` - Essential for QtQuick.Dialogs
- `qt5.qtquickcontrols2` - Modern QML controls
- `qt5.qtdeclarative` - QML engine
- `qt5.qtgraphicaleffects` - QML visual effects

- `qt5.qtwebengine` - Disabled on macOS (build issues)
- All WebEngine-related cmake flags disabled
- Qt6 references completely removed from Qt5 variants

- Added conditional macOS framework linking
- Disabled Qt error window on macOS (`withQtErrorWindow = false`)
- Disabled Qt webview completely (`withQtWebview = false`)
- Added macOS-specific cmake flags and environment variables

- Updated to v1.4.1 with correct source hash
- Updated fetchFromGitHub hash for new version

- Added `qtquickcontrols` to fix "QtQuick.Dialogs not installed" error
- Ensured all required QML modules are available
- Fixed runtime QML module loading issues

- Same framework and build configuration as client
- Proper Qt5 wrapper configuration
- PATH injection for client dependency

✅ Successful compilation on macOS
✅ Binary launches without fatal errors
✅ GUI initialization successful
✅ Version list loading works (1798 entries loaded) ✅ QML engine starts properly
⚠️ Minor deprecation warnings (expected with Qt5)

- Uses clangStdenv for better macOS compatibility
- Hardens disabled for libc_shim compatibility
- Proper cmake configuration for cross-platform builds

- QT_STYLE_OVERRIDE unset to prevent startup issues
- Qt wrapper args properly configured
- Framework paths correctly set for dylib resolution

This implementation provides a fully functional Minecraft Bedrock Edition launcher on macOS using Qt5, with all WebEngine dependencies removed and proper native macOS integration through Cocoa frameworks.

Fixes: Linux-only package, Qt6 WebEngine build issues on macOS
Adds: Complete macOS Apple Silicon support, Qt5 stability.

Note: Much of this commit message and some of the code were prepared using LLMs.

In addition, since I received help from the original "mcpelauncher-client" and "mcpelauncher-ui-qt" packages, I added the maintainers (@Aleksanaa, @Morxemplum, @phanirithvij) of these packages along with myself to the maintainers section.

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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424123
base-commit: 6d97fbb83e8bf4602bd6a5215c70966b950aa5e3
