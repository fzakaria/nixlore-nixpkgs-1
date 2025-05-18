From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Sun, 18 May 2025 14:31:00 +0000
Message-ID: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor of the approach to defining tree-sitter grammars. This is intended to provide a simpler way to declare grammar sources as well as removing custom update logic in favour of `nix-update`.

Key items in this PR:
- grammars are now [defined as attrsets](https://github.com/kimburgess/nixpkgs/blob/tree-sitter/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix) using a [flakeref](https://nix.dev/manual/nix/2.24/command-ref/new-cli/nix3-flake#url-like-syntax) style URL
- grammar sources are fetched via an archive snapshot, rather than `fetchgit`.
- automatic package updates via [current nixpkgs conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) are enabled by default
- each grammar can be [tagged with metadata (version, license, maintainers etc)](https://github.com/kimburgess/nixpkgs/blob/c43d729624d0021a330d8f77668b88acb984893b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix#L401-L412), or any other attributes to be forward to `buildGrammar`.
- package version is checked for consistency with the version defined in source
- non-standard parser location / multi-grammar repos are supported directly with no extra config
- external API kept unchanged (although I think a few items could be improved, but intentionally out of scope here).

With tree-sitter usage becoming more widespread this may also provide a means to define grammars in one point, that can then be re-used and referenced across other tools in nixpkgs.

## Example usage

To declare a new grammar, insert an entry in [grammars-sources.nix](https://github.com/kimburgess/nixpkgs/blob/tree-sitter/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix) with a [fake hash placeholder](https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-fetchers-updating-source-hashes):
```nix
latex = {
  version = "0.42.0";
  url = "github:vandelay-industries/tree-sitter-latex";
  hash = "";
}
```
This will expand to an element within `pkgs.tree-sitter.grammars` when built that matches common conventions for tree-sitter grammar repos:
```nix
{
  tree-sitter-latex = {
    language = "latex";
    version = "0.42.0";
    src = fetchFromGitHub {
      owner = "vandelay-industries";
      repo = "tree-sitter-latex";
      ref = "v0.42.0";
      hash = "";
    };
  };

  # ...
}
```
Each of these entries are passed to [buildGrammar](https://github.com/kimburgess/nixpkgs/blob/a2c2138d143235c55623b416785ebc6b5aaf9e16/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix) and in turn populate `pkgs.tree-sitter-grammars`.

Attempt to build the new grammar: `nix-build -A tree-sitter-grammars.tree-sitter-latex`. This will fail - review the the downloaded source, extract the hash and update the source definition.

To pin to a specific ref (either tag or commit hash), append this to the source url to override the default version tag:
```nix
latex = {
  version = "0.42.0";
  url = "github:vandelay-industries/tree-sitter-latex/ccfd77db0ed799b6c22c214fe9d2937f47bc8b34";
  hash = "";
}
```
The URL field curently supports `github:` (`fetchFromGitHub`), `gitlab:` (`fetchFromGitLab`), and `sourcehut:` (`fetchFromSourcehut`) but can be exanded as other sources are required. To use [other fetchers](https://nixos.org/manual/nixpkgs/unstable/#chap-pkgs-fetchers), specify the `src` attribute directly:
```nix
foolang = {
  version = "0.42.0";
  src = fetchtorrent {
    config = {
      peer-limit-global = 100;
    };
    url = "magnet:?xt=urn:btih:dd8255ecdc7ca55fb0bbf81323d87062db1f6d1c";
    hash = "";
  };
}
```
Additional attributes in the source are forwarded to `buildGrammar` and upward to `mkDerivation` to enable default to be modified as required. This includes metadata, as well as any other attributes used by the build process.
```nix
  netlinx = {
    version = "1.0.3";
    url = "github:norgate-av/tree-sitter-netlinx";
    hash = "sha256-ZG3zeE/6FYb+D9WrTNocXjbNJr3re7ajmaanBlSgfo4=";
    meta = {
      license = lib.licenses.mit;
      maintainers = with lib.maintainers; [
        kimburgess
      ];
    };
  }
```
## General notes

- No grammar sources have been updated or changed as part of this PR. I think that should happen, but not here as each likely requires its own discussion. For example, there are a lot of grammars that have versions under the `tree-sitter` org but these are not what's packaged currently in nixpkgs. In some cases there are likely good reasons for this, others maybe not.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/408414
base-commit: 68f48a6295d7c9e1086b6122f255194874bd0c83
