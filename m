From: "carschandler" <carschandler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `basedpyright` seems to lack access to the packaged typeshed stubs
Date: Wed, 24 Jul 2024 21:44:14 +0000
Message-ID: <329741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329741
X-GitHub-Login: carschandler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `nixpkgs#basedpyright`, I'm getting weird errors like `Stub file not found for "os"` and `"str" is not defined` that seem to indicate that it can't find the built-in typeshed files that come with the package. I can find the `typeshed-fallback` directory in the `$out` directory, so they are definitely being packaged at the least.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `basedpyright` via nix
2. Install `lspconfig` for neovim and use the minimal configuration to enable `basedpyright`
3. Start writing a minimal python file:
```python
o: str
```
### Expected behavior
`basedpyright` is able to resolve what `str` is

### Additional context
When using `basedpyright` from `conda-forge`, the issue is not present when using the same neovim config. I also tried forcing it to load from the path using `basedpyright -t` but to no avail.

### Notify maintainers

@kiike
@GaetanLepage

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.153.1-microsoft-standard-WSL2, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329741
