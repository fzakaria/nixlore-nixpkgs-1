From: "lgvo" <lgvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvim-treesitter: Hash mismatch in fixed-output derivation
Date: Wed, 09 Apr 2025 19:03:19 +0000
Message-ID: <397444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397444
X-GitHub-Login: lgvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

System was working fine, but after I'm getting a hash mismatch from one of the dependencies in nvim-treesitter.

error: hash mismatch in fixed-output derivation '/nix/store/xgz9d28qwwy2rn7bhzsrxlzcvjbhj9gl-source.drv':
         specified: sha256-eDJRTLYKHcL7yAgFL8vZQh9zp5fBxcZRsWChp8y3Am0=
            got:    sha256-UBGVc98lrtTCp/kYDEFM/8iG9n7Tekx+xbE7Wdyp2uQ=

### Steps to reproduce

nix flake update

darwin-rebuild switch --flake /private/etc/nix-darwin#MacBook-Pro

Also tried just updating nixpkgs, same issue.

### Expected behaviour

Build it without errors (no hash mismatch)

### Screenshots

```
error: hash mismatch in fixed-output derivation '/nix/store/xgz9d28qwwy2rn7bhzsrxlzcvjbhj9gl-source.drv':
         specified: sha256-eDJRTLYKHcL7yAgFL8vZQh9zp5fBxcZRsWChp8y3Am0=
            got:    sha256-UBGVc98lrtTCp/kYDEFM/8iG9n7Tekx+xbE7Wdyp2uQ=
error: 1 dependencies of derivation '/nix/store/yp6wfcx0hv29hkxlp9nxxvpc5naj3k5v-ocamllex-grammar-0.0.0+rev=c5cf996.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m5nh9lhlw3vgigfwzxss3lkkn38kwzlk-vimplugin-treesitter-grammar-ocamllex.drv' failed to build
```

### Relevant log output

```console

```

### Additional context

Fixing nixpkgs to an previous commit fixed the issue for me: `nixpkgs.url = "github:NixOS/nixpkgs/b6f910a2f73fdbdcb71371dbbecd2c697a8e7c95";`

### System metadata

> nix-shell -p nix-info --run "nix-info -m"
```
these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/1da2c6rrgy6vi6yw7x00ryncwmyf0s0p-DarwinTools-1
  /nix/store/cqw3z5z8vrz0m53c5v5ypganvmf82djb-nix-info
copying path '/nix/store/1da2c6rrgy6vi6yw7x00ryncwmyf0s0p-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/cqw3z5z8vrz0m53c5v5ypganvmf82djb-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.2.1) 2.27.1`
 - nixpkgs: `/nix/store/0cic1diia69573akxcmqr4vd9jx86yf3-source`
 ```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

No maintainer on the search, I'm pinging the latest contributor that added the change. @khaneliman 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397444
