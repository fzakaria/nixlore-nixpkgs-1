From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] treefmt: refactor `withConfig` and `buildConfig` to use `evalConfig`
Date: Tue, 13 May 2025 06:53:41 +0000
Message-ID: <406685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406685
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces a new modules-based implementation that is used by both `withConfig` and `buildConfig`.

Previously we used a module eval for `settings`. This PR makes it so that all args passed to `withConfig` are now module options.

`settings` is now a submodule of the wider `evalConfig` configuration. While it currently has no declared options and could just be `mkOption { inherit (settingsFormat) type; }`, keeping `settings` as a submodule-type will minimise breaking changes and allow for declaring sub-options in the future.

As well as being a better overall design (IMO), using a module eval enables adding additional options in the future. E.g. we could add `programs` options similar to those maintained by treefmt-nix. See https://github.com/numtide/treefmt-nix/issues/349

### Documentation

_EDIT: Dropped from this PR. I will address generating function & option docs in a follow up. Changes stashed [here](https://github.com/NixOS/nixpkgs/compare/31eef1e9520b0c4468362eca98296d040c9679e3...deb8ce43e5dbb6fb913f858e83357b0e401ba4eb)._

Details

Using the module system also enables us to generate reference docs.

I've added a section to the nixpkgs manual which includes generated reference docs for the `treefmt.evalConfig` options.

Screenshot

![image](https://github.com/user-attachments/assets/fbeaccea-472f-4001-901f-8a236da40f38)

I'd like to flesh the manual section out a bit more, as currently it is effectively just a blank page to put the generated docs. Ideally, the various `treefmt.*` functions would have docs and examples, although I'm hesitant to increase the scope of this PR by writing loads of documentation.

~~I don't see a good way to include options in the nix doc-comments or include doc-comments in the manual. Maybe the doc-comments should just link to the manual?~~ EDIT: we can generate function docs using `nixdoc`.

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
  - `nix-build -A treefmt.tests`
  - `nix-build -A nixfmt-tree.tests`
  - `nix-build doc`
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

cc @NixOS/nix-formatting @brianmcgee @zimbatm

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/406685
base-commit: 1d7b8e379c89c57e1931cb09ff770a6f11f1e37f
