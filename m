From: "Jake-Moss" <Jake-Moss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313 --enable-experimental-jit
Date: Fri, 02 Aug 2024 12:40:29 +0000
Message-ID: <331764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331764
X-GitHub-Login: Jake-Moss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I'm attempting to build Python 3.13.0b4 with the new experimental JIT. However supplying the configure flag breaks the build, noting that it cannot find `python3`. Just removing the `--enable-experimental-jit` is enough for it to build correctly.

Steps to reproduce the behaviour:
1. Grab the `flake.nix` from the build logs below
1. Note it overrides `configureFlags` adding `"--enable-experimental-jit"` and adds the required `clang_18`  and `llvm_18` as [mentioned here](https://github.com/python/cpython/blob/main/Tools/jit/README.md).
2. `nix build .#python313_JIT` with attached flake

### Build log

[Here's the build log,  `flake.nix`, and `flake.lock` ](https://gist.github.com/Jake-Moss/639967d0020109ca5a3dc2ead60c10e9) of a plain `python313` build failure when enabling the experimental JIT.

### Additional context

This seems to stem [from this line](https://github.com/python/cpython/blob/bd3d31f380cd451a4ab6da5fbfde463fed95b5b5/configure.ac#L1842) within the `configure.ac`. It seems the `PYTHON_FOR_REGEN` is not being correctly found.

I can build `3.13.0b4` from source outside of nix with a default configuration and `--enable-experimental-jit`.

Supplying the build with `pkgs.python313` as a `buildInput` or `nativeBuildInputs` resolves this particular issue but only leads to a rather uninformative `KeyError: 6`. [Relevant gist here](https://gist.github.com/Jake-Moss/5076097a387404a966fe8aa59fe4a79f). `KeyError` is on line `2835`.

No change on unstable.

### Notify maintainers

No maintiners listed in the `meta.maintainers` but @mweinelt and @tjni are listed as the Python team members.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/9j1f45904jshhlsmb9ljqaxdkg86ajl2-nix-info
copying path '/nix/store/9j1f45904jshhlsmb9ljqaxdkg86ajl2-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.9-1-default, openSUSE Tumbleweed, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - nixpkgs: `/nix/store/73jd5krdaw6r94zwfra7bi6qxw4lr0dp-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331764
