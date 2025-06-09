From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.*.ghcWithPackages: broken on macOS
Date: Mon, 09 Jun 2025 22:37:43 +0000
Message-ID: <415436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415436
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

`master` since #411741 (thanks @sternenseemann for bisecting)

### Describe the bug

`ghcWithPackages` derivations fail to build on macOS:

```
$ nix log /nix/store/ifi5mqp57iyb95c3xlzrflgcypq8xzy5-ghc-9.10.1-with-packages.drv | tail
...
/nix/store/i5gjwj9cnd74f7hvrq677vvyfm6alcpr-ghc-9.10.1/lib/ghc-9.10.1/lib/package.conf.d:
package.cache: Keeping existing link to /nix/store/dbhaj1v41x6zbmanczjik2bhp0l7fnj3-rio-0.1.22.0/lib/ghc-9.10.1/lib/package.conf.d/package.cache
package.cache.lock: Keeping existing link to /nix/store/dbhaj1v41x6zbmanczjik2bhp0l7fnj3-rio-0.1.22.0/lib/ghc-9.10.1/lib/package.conf.d/package.cache.lock
...
find: '${pkgroot}/../lib/aarch64-osx-ghc-9.10.1': No such file or directory
```

### Steps to reproduce

In the top-level of a Nixpkgs checkout, `nix build --file ...` the following expression:

```nix
let
  pkgs = import ./. { };
in
pkgs.haskell.packages.ghc9101.ghcWithPackages (hsPkgs: [
  hsPkgs.unordered-containers
])
```

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/wiggles/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0vn9444lszwlxrg98krrpyfdl4hgdzy6-lix-2.93.0/share`
 - nixpkgs: `/nix/store/9cdyyswz19r66knbyscl7l42k69vhbib-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@sternenseemann?


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415436
