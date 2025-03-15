From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treefmt: add configuration wrappers
Date: Sat, 15 Mar 2025 14:37:54 +0000
Message-ID: <390147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390147
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

This PR adds some functions to the treefmt package that allow users to produce a treefmt config file and/or a wrapped treefmt package from structured settings modules.

- `treefmt.buildConfig` builds a treefmt.toml file using a freeform module
- `treefmt.withConfig` builds a treefmt package wrapped with a config

Also:
- Added myself as a package maintainer
- Added basic tests for the new functions

## Motivation

It is inspired by [treefmt-nix](https://github.com/numtide/treefmt-nix) and the new [nixfmt-tree wrapper package](https://search.nixos.org/packages?channel=unstable&show=nixfmt-tree&type=packages&query=nixfmt-tree) recently added by @infinisil.

Hopefully, the implementation here could be used by the new nixfmt-tree package, ideally simplifying its implementation. To keep this PR's scope minimal, I've not done that here.

## Freeform options module

I also experimented locally with a `settings.nix` module that defined some options & defaults for the treefmt.toml file. I've not included that in this PR to keep the scope minimal. It also sees somewhat pointless to add module options without a clear way to document them; currently the nixpkgs manual does use nixos-render-docs, but it is hard-coded to render only the top-level pkgs `config` options.

**Local `settings.nix` commit**
```diff
commit f23edc22568005eae80e3a4ca411b4c4cb20af46
Author: Matt Sturgeon <matt@sturgeon.me.uk>
Date:   Wed Mar 5 03:12:47 2025 +0000

    treefmt: add default settings module
    
    Based on the config scheme in treefmt-nix:
    https://github.com/numtide/treefmt-nix/blob/94ae23/module-options.nix

diff --git a/pkgs/by-name/tr/treefmt/build-config.nix b/pkgs/by-name/tr/treefmt/build-config.nix
index 6f8b672d8e54..8a37961f3233 100644
--- a/pkgs/by-name/tr/treefmt/build-config.nix
+++ b/pkgs/by-name/tr/treefmt/build-config.nix
@@ -7,6 +7,8 @@ let
   settingsFormat = formats.toml { };
   configuration = lib.evalModules {
     modules = [
+      # TODO: document the settings options in the nixpkgs manual
+      ./settings.nix
       {
         freeformType = settingsFormat.type;
       }
diff --git a/pkgs/by-name/tr/treefmt/settings.nix b/pkgs/by-name/tr/treefmt/settings.nix
new file mode 100644
index 000000000000..cb8b24f5903e
--- /dev/null
+++ b/pkgs/by-name/tr/treefmt/settings.nix
@@ -0,0 +1,59 @@
+{ lib, config, ... }:
+let
+  inherit (lib) types;
+
+  # Coerce paths and packages into exe strings
+  toExeStr = p: if builtins.isPath p then "${p}" else lib.getExe p;
+  exeType = types.coercedTo (types.either types.package types.path) toExeStr types.str;
+
+  # Type for `formatter.*`
+  formatterType = types.submodule {
+    inherit (config._module) freeformType;
+    options = {
+      command = lib.mkOption {
+        description = "Executable obeying the treefmt formatter spec";
+        type = exeType;
+      };
+      options = lib.mkOption {
+        description = "List of arguments to pass to the command";
+        type = types.listOf types.str;
+        default = [ ];
+      };
+      includes = lib.mkOption {
+        description = "List of files to include for formatting. Supports globbing.";
+        type = types.listOf types.str;
+      };
+      excludes = lib.mkOption {
+        description = "List of files to exclude for formatting. Supports globbing. Takes precedence over the includes.";
+        type = types.listOf types.str;
+        default = [ ];
+      };
+    };
+  };
+in
+{
+  options = {
+    excludes = lib.mkOption {
+      description = "A global list of paths to exclude. Supports glob.";
+      type = types.listOf types.str;
+      default = [ ];
+      example = [ "./node_modules/**" ];
+    };
+    on-unmatched = lib.mkOption {
+      description = "Log paths that did not match any formatters at the specified log level.";
+      type = types.enum [
+        "debug"
+        "info"
+        "warn"
+        "error"
+        "fatal"
+      ];
+      default = "warn";
+    };
+    formatter = lib.mkOption {
+      type = types.attrsOf formatterType;
+      default = { };
+      description = "Set of formatters to use";
+    };
+  };
+}
```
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
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/390147
base-commit: 99074a699205065e221ece655bef99fd9a264ab0
