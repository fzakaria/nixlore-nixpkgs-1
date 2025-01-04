From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `<pkg>.overridePythonAttrs { .. }` does not support `.override`
Date: Sat, 04 Jan 2025 18:46:02 +0000
Message-ID: <370936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370936
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The result of `<pkg>.overridePythonAttrs { .. }` is missing a `.override` attribute.

This differs from the behavior of `overrideAttrs`, and makes it impossible to override packages in some NixOS services that call `package.override` (e.g. https://github.com/NixOS/nixpkgs/blob/01988fe46ef80fd060eaeafb31dc1f4b645dcce4/nixos/modules/services/misc/paperless.nix#L200).

## Steps To Reproduce
```
nix-repl> pkgs.python3Packages.six.overridePythonAttrs {} ? override
false
```
Note that the result of `<pkg>.overrideAttrs` does have the `override` attribute, and it seems to behave as expected (although `overrideAttrs` does not behave as intended on results of `buildPythonPackage`):
```
nix-repl> (pkgs.python3Packages.six.overrideAttrs {}).override { buildPythonPackage = null; }
...
error: attempt to call something which is not a function but null: null
```
## Expected behavior

`<pkg>.overridePythonAttrs { .. }` should have a `.override` attribute, and this should have the same behavior as `(<pkg>.overrideAttrs { .. }).override` (namely, allowing one to replace arguments of the original derivation).

## Additional context

It seems that the following commit removed the `override` attribute from the result of `overridePythonAttrs`: https://github.com/NixOS/nixpkgs/commit/58bfe741230877e32be930a581bd2f89980b40d5

However, prior to this commit, the `override` attribute did not work in the same way as it does for `overrideAttrs`; instead, it appears to silently fail to replace arguments:
```
nix-repl> :lf github:nixos/nixpkgs/168b78645b485176babf8353dfff1511c659b858 # parent of 58bfe74
nix-repl> pkgs = legacyPackages.x86_64-linux
nix-repl> (pkgs.python3Packages.six.overridePythonAttrs {}).override { buildPythonPackage = null; }
«derivation /nix/store/q18h7hmjqhi3b371q9mr9b40xyypr67k-python3.12-six-1.16.0.drv»
```
Possibly related: https://github.com/NixOS/nixpkgs/issues/267293

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 24.11 (Vicuna), 24.11.20241231.edf04b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/mr3pq6jnd0j7vny01q8r8a2ij8z2mn2d-source

## Notify maintainers

@FRidh

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370936
