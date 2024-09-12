From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvim-treesitter not linking grammars
Date: Thu, 12 Sep 2024 20:42:00 +0000
Message-ID: <341442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341442
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I noticed that nvim wasn't loading any of my treesitter plugins. I decided to check the plugin directory.

```
$ nix build 'nixpkgs#vimPlugins.nvim-treesitter.withAllGrammars' --no-link --print-out-paths
/nix/store/8iwi6pzi9690yl1l0dv3r497hml7zylf-vimplugin-nvim-treesitter-2024-08-04

$ nix path-info --recursive /nix/store/8iwi6pzi9690yl1l0dv3r497hml7zylf-vimplugin-nvim-treesitter-2024-08-04
/nix/store/cjnmdi9chk0fhjy8p8dq8inxqr4p3vk7-libunistring-1.2
/nix/store/04hj9k1gyv26b9gdmcmw3l3bbi124xxi-libidn2-2.3.7
/nix/store/3ilxy06yvz70vg6ld86kyjr6qb248vd6-gcc-13.3.0-libgcc
/nix/store/mrsnnz2nmnb4mrma1bfv6inmy2k3k3k8-xgcc-13.3.0-libgcc
/nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52
/nix/store/zx9zgvy2nsxcmpn0fzx277m5lk352cdf-gcc-13.3.0-lib
/nix/store/cxz2iaaaipqbf2slznyaazx81d27imlh-gmp-with-cxx-6.3.0
/nix/store/p610ybx1pp15lnxxdggm3nmaq31whnvi-attr-2.5.2
/nix/store/gda8zjgw0s8zzg5ijza7p12zf5c4b0b0-acl-2.3.2
/nix/store/vb8mdklw65p9wikp97ybmnyay0xzipx3-coreutils-9.5
/nix/store/vpvy79k1qq02p1vyqjk6nb89gwhxqvyb-bash-5.2p32
/nix/store/8iwi6pzi9690yl1l0dv3r497hml7zylf-vimplugin-nvim-treesitter-2024-08-04
```

hm. something is very wrong here. it isn't pulling in any grammars. let's investigate:

https://github.com/NixOS/nixpkgs/blob/7a33145986fa450a1e202728ad485755c28558e9/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix#L43-L45

ok, so it's looking for a file at `parser/${name}.so`. what does the grammar derivation look like?

```
$ nix build 'nixpkgs#vimPlugins.nvim-treesitter.withAllGrammars' --no-link --print-out-paths
/nix/store/8iwi6pzi9690yl1l0dv3r497hml7zylf-vimplugin-nvim-treesitter-2024-08-04

$ eza -lT /nix/store/9g0g0gbgn4n7w4mlrlzp0r7yjwd1wn3f-nix-grammar-0.0.0+rev=68d3b79
dr-xr-xr-x    - root 31 Dec  1969 /nix/store/9g0g0gbgn4n7w4mlrlzp0r7yjwd1wn3f-nix-grammar-0.0.0+rev=68d3b79
.r-xr-xr-x 106k root 31 Dec  1969 ├── parser
dr-xr-xr-x    - root 31 Dec  1969 └── queries
.r--r--r-- 2.7k root 31 Dec  1969    ├── highlights.scm
.r--r--r-- 1.4k root 31 Dec  1969    ├── injections.scm
.r--r--r-- 1.2k root 31 Dec  1969    └── locals.scm

$ file /nix/store/9g0g0gbgn4n7w4mlrlzp0r7yjwd1wn3f-nix-grammar-0.0.0+rev=68d3b79/parser
/nix/store/9g0g0gbgn4n7w4mlrlzp0r7yjwd1wn3f-nix-grammar-0.0.0+rev=68d3b79/parser: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
```

So the parser is ending up at `$out/parser` instead of `$out/parser/${language}.so`. What does the grammar derivation's source look like?

https://github.com/NixOS/nixpkgs/blob/7a33145986fa450a1e202728ad485755c28558e9/pkgs/development/tools/parsing/tree-sitter/grammar.nix#L7

Checking `git blame`, this code has been in place for years.

Checking `git blame` for `nvim-treesitter`, I find https://github.com/NixOS/nixpkgs/commit/54f33c58c45e4677699162dbd864adfd363377e1. It was merged three weeks ago.

I see that https://github.com/NixOS/nixpkgs/pull/341079 is open. I couldn't find any information on this problem with GitHub search...

Could that PR be merged quicker please? My editor setup is broken now :(

### Notify maintainers

@stephen-huan 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7, NixOS, 24.11 (Vicuna), 24.11.20240831.5154507`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20240807_cfe66dbe`
 - nixpkgs: `/nix/store/fa03w7hljdlqzqxlh68cmhhp8yr8msk7-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341442
