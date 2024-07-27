From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] freshBootstrapTools: refactor to use callPackage style for Darwin
Date: Sat, 27 Jul 2024 18:40:16 +0000
Message-ID: <330481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330481
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for changes

Removing a top-level `with` in `pkgs/stdenv/darwin/make-bootstrap-tools.nix` (#208242). Providing clarity on the relationship between each of the bootstrap steps for Darwin.

## Description of changes

- [x] Extracted each derivation into its own package.
- [x] On new files, ran `nixfmt`.
- [x] Used explicit attrset building instead of `rec`.

## Things done

On master, ran this command: 

```
nix-instantiate --eval --system x86_64-darwin -A freshBootstrapTools.build.outPath -A freshBootstrapTools.bootstrapTools.outPath -A freshBootstrapTools.bootstrapFiles.unpack.outPath -A freshBootstrapTools.bootstrapFiles.bootstrapTools -A freshBootstrapTools.test.outPath -A freshBootstrapTools.test-pkgs.stdenv.outPath
```

Then, on this branch, ran the same command, and saw no change.

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330481
base-commit: 2d53b6bb55208418412c3a9a1dd441f3fa0461d4
