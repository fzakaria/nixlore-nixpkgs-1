From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pythonPackages.pyjson5` is not the same as `pyjson5` on PyPI
Date: Sun, 05 May 2024 06:21:13 +0000
Message-ID: <309199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309199
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pythonPackages.pyjson5` is currently an alias for `pythonPackages.json5`, which is `json5` on PyPI. However, there's another completely unrelated package named `pyjson5` on PyPI, which Nixpkgs doesn't package at the moment. I think `pythonPackages.pyjson5` should refer to that one (or be removed to avoid confusion).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p python3Packages.pyjson5`
2. `python3`
3. `import pyjson5`

### Expected behavior
The import succeeds and can be used to access the `pyjson5` module.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I ran into this while trying to package something that depends on pyjson5 (https://github.com/f4pga/prjxray), and was very confused why pyjson5 wasn't being found even though it was in my `dependencies`.

### Notify maintainers

@veehaitch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/liam/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309199
