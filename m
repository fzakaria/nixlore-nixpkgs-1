From: "alioguzhan" <alioguzhan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dkjson
Date: Tue, 13 Aug 2024 14:24:01 +0000
Message-ID: <334395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334395
X-GitHub-Login: alioguzhan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. run `sudo nixos-rebuild switch`

### Build log
```shell
error: hash mismatch in fixed-output derivation '/nix/store/jl63hzr355zarhjlr50v887giyq8062n-dkjson-2.8.tar.gz.drv':
         specified: sha256-CfpgoEECteMiqwa51Zt6oPKcChnHVCFfikHzoWT5SUs=
            got:    sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=
error: 1 dependencies of derivation '/nix/store/30nks9npxlhh4n9zha5xs3wzfa34jx0s-lua5.1-dkjson-2.8-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1cym0aphd8fw7xzss80di93a15jbz1h1-lua5.1-busted-2.2.0-1.drv' failed to build
building '/nix/store/8h28h1lbz7k9wwbrq6mqi2ad7a9vas0r-boot.json.drv'...
error: 1 dependencies of derivation '/nix/store/xjzy4282ll1w467k15bl3w2mc6h4bxyl-vimplugin-lua5.1-haskell-tools.nvim-4.0.0-1-unstable-4.0.0-1.drv' failed to build
copying path '/nix/store/f6jcw9nkfp8ir7iqmcyindaj097089vh-evolution-data-server-3.52.4' from 'https://cache.nixos.org'...
copying path '/nix/store/zxc3sc2asnywf7xdshp9r5vda6bvhic3-evolution-data-server-3.52.4' from 'https://cache.nixos.org'...
copying path '/nix/store/sjsmwkzvwmf6zailhbfphl5mhcmh43b7-gfbgraph-0.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/cch53zlc88vir0vh6qilip910fnwz6w6-grilo-plugins-0.3.16' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/9gisw4b8j7q2yx3n02f70pbspx0mrwln-neovim-0.10.1.drv' failed to build

```
### Additional context

I guess this is the order of cause:

`Neovim` -> `haskell-tools.nvim` -> `busted (lua)` -> `dkjson (lua)`

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuna), 24.11pre662544.cb9a96f23c49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos, nixos-stable-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334395
