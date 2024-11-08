From: "johanneskastl" <johanneskastl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collision between vimPlugins.vim-vagrant and vimPlugins.ansible-vim
Date: Fri, 08 Nov 2024 15:14:09 +0000
Message-ID: <354514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354514
X-GitHub-Login: johanneskastl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am trying to install both `vimPlugins.ansible-vim` and `vimPlugins.vim-vagrant`. But there is a collision

### Steps To Reproduce

1. Add both packages to your nix file, in my case my home-manager configuration file.
2. Start a build, in my case run `home-manager switch`
3. Error:

```
building '/nix/store/nqkip1iqns79wafcprmnzyfh1ld2sfi2-home-manager-path.drv'...
error: collision between `/nix/store/ppcsacczshkp57iannc68f40z5wla7q2-vimplugin-vim-vagrant-2018-11-11/LICENSE' and `/nix/store/i6qi3mm4yrv56cxqsczzlrcdrjxh8k7v-vimplugin-ansible-vim-2023-10-29/LICENSE'
error: builder for '/nix/store/nqkip1iqns79wafcprmnzyfh1ld2sfi2-home-manager-path.drv' failed with exit code 25;
       last 1 log lines:                                                                                              
       > error: collision between `/nix/store/ppcsacczshkp57iannc68f40z5wla7q2-vimplugin-vim-vagrant-2018-11-11/LICENSE' and `/nix/store/i6qi3mm4yrv56cxqsczzlrcdrjxh8k7v-vimplugin-ansible-vim-2023-10-29/LICENSE'
       For full logs, run 'nix log /nix/store/nqkip1iqns79wafcprmnzyfh1ld2sfi2-home-manager-path.drv'.
error: 1 dependencies of derivation '/nix/store/aan9c4bj3pj3gd1pv3pfyvhb8i0x773s-home-manager-generation.drv' failed to build
```

### Expected behavior
There should be no collision, especially not on a `LICENSE` file...

### Notify maintainers

### Metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/aaxgw1jmxv612qrvq84sxkh2zzn8q193-nix-info
copying path '/nix/store/aaxgw1jmxv612qrvq84sxkh2zzn8q193-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.6-300.fc41.x86_64, Fedora Linux, 41.20241108.0 (Kinoite), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/var/home/ojkastl/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354514
