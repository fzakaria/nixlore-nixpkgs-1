From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 09:26:52 +0000
Message-ID: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

feat(freedownloadmanager): init at 6.19.0

Adds Free Download Manager (FDM), a proprietary download manager. Its homepage is https://www.freedownloadmanager.org/

Packaged by extracting the official .deb release using `dpkg-deb`. The
package relies on `autoPatchelfHook` and `wrapGAppsHook` for
integration.

Dependencies added include:
- libpulseaudio (required by bundled QtMultimedia)
- xcbutilcursor, xcbutilwm, xcbutilimage, xcbutilkeysyms,
  xcbutilrenderutil (required by bundled Qt platform plugins)
- libpqxx, unixODBC (dependencies of bundled Qt SQL plugins)
- Various GStreamer plugins (gst_all_1) for media handling.

The pre-built binaries include Qt SQL plugins (`libqsqlmimer.so`,
`libqsqlmysql.so`) that link against optional database libraries
(`libmimerapi.so`, `libmysqlclient.so.21`) which are not needed for FDM
and not readily available (Mimer) or desired as required dependencies.

I tried to use the standard `autoPatchelfIgnoreMissing` attribute to
ignore these libraries failed during testing (NixOS unstable channel `24.11`
as of 2025-04-05). I'm not exactly sure why but might relate to hook
interactions or specifics of the hook version used in this Nixpkgs revision.

So, as a workaround, `patchelf --remove-needed` is used manually
during the `installPhase` to remove these specific unwanted dependency
references from the affected Qt SQL plugin binaries. This does allow the
rest of `autoPatchelfHook` to succeed. Future maintainers might revisit
using `autoPatchelfIgnoreMissing` if hook behavior changes in later
Nixpkgs versions. So keep an eye out of for that.

**Notes:**
- The source URL uses `/latest/`, which might point to a different file
  in the future even for the same version, potentially breaking the
  hash. A stable, versioned URL is preferred if one can be found.
  Version 6.19.0 corresponds to the hash used as of testing.
- FDM is `unfree`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html)) - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages - [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage) - [x] Tested basic functionality of all binary files (usually in `./result/bin/`) - [ ] [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes) - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md). ---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/396271
base-commit: 6230e0277f9371c0c98434ac279f7a30d724ba39
