From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Fri, 27 Sep 2024 09:27:09 +0000
Message-ID: <344849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Closes #332580 (there should be more, please point out in comments)

Nvim's implementation tree-sitter is mostly incompatible with queries in its grammars. All compatible queries are [vendored with treesitter](https://github.com/nvim-treesitter/nvim-treesitter/tree/f027762/queries). I allow copying queries at all for [this use case](https://github.com/NixOS/nixpkgs/pull/321550#issuecomment-2186207920).

This PR makes queries optional and togglable by override, like this `(neovimUtils.grammarToPlugin tree-sitter-grammars.tree-sitter-nu).overrideAttrs { installQueries = true; }` (or `vimPlugins.nvim-treesitter-parsers.markdown.overrideAttrs { installQueries = true; }`).

By default queries are not installed, because `:TSInstall` also installs only `.so` files. I also didn't want to introduce any breaking change

I tested these three use cases:
Queries are in `queries/LANG/*.scm` (https://github.com/NixOS/nixpkgs/pull/321550#issuecomment-2283363308)
```
(neovimUtils.grammarToPlugin tree-sitter-grammars.tree-sitter-nu).overrideAttrs { installQueries = true; }

$ eza --tree /nix/store/qwkg0v0nxidv1k5vh45vyfig0m91gbr6-vimplugin-treesitter-grammar-nu
/nix/store/qwkg0v0nxidv1k5vh45vyfig0m91gbr6-vimplugin-treesitter-grammar-nu
├── parser
│  └── nu.so -> /nix/store/4m6szkjbhfvlb8rhl974k53akks5v4bw-tree-sitter-nu-grammar-0.22.6/parser
└── queries
   └── nu
      ├── highlights.scm -> /nix/store/4m6szkjbhfvlb8rhl974k53akks5v4bw-tree-sitter-nu-grammar-0.22.6/queries/nu/highlights.scm
      ├── indents.scm -> /nix/store/4m6szkjbhfvlb8rhl974k53akks5v4bw-tree-sitter-nu-grammar-0.22.6/queries/nu/indents.scm
      └── injections.scm -> /nix/store/4m6szkjbhfvlb8rhl974k53akks5v4bw-tree-sitter-nu-grammar-0.22.6/queries/nu/injections.scm
```
Queries are in `queries/*.scm`
```
(neovimUtils.grammarToPlugin tree-sitter-grammars.tree-sitter-koka).overrideAttrs { installQueries = true; }

$ eza --tree /nix/store/zjd0vgkmdr8r654z70kp3i9qw25np4ap-vimplugin-treesitter-grammar-koka
/nix/store/zjd0vgkmdr8r654z70kp3i9qw25np4ap-vimplugin-treesitter-grammar-koka
├── parser
│  └── koka.so -> /nix/store/h0iigwbr000s98xm8gx2814vjzmjb1f9-tree-sitter-koka-grammar-0.22.6/parser
└── queries
   └── koka
      ├── highlights.scm -> /nix/store/h0iigwbr000s98xm8gx2814vjzmjb1f9-tree-sitter-koka-grammar-0.22.6/queries/highlights.scm
      ├── indents.scm -> /nix/store/h0iigwbr000s98xm8gx2814vjzmjb1f9-tree-sitter-koka-grammar-0.22.6/queries/indents.scm
      ├── injections.scm -> /nix/store/h0iigwbr000s98xm8gx2814vjzmjb1f9-tree-sitter-koka-grammar-0.22.6/queries/injections.scm
      └── locals.scm -> /nix/store/h0iigwbr000s98xm8gx2814vjzmjb1f9-tree-sitter-koka-grammar-0.22.6/queries/locals.scm
```
Grammar provided by `vimPlugins.nvim-treesitter-parsers`
```
vimPlugins.nvim-treesitter-parsers.markdown.overrideAttrs { installQueries = true; }

$ eza --tree /nix/store/klwvxgkcg6nfmd4278lzhcfl7hakjw1k-vimplugin-treesitter-grammar-markdown
/nix/store/klwvxgkcg6nfmd4278lzhcfl7hakjw1k-vimplugin-treesitter-grammar-markdown
├── parser
│  └── markdown.so -> /nix/store/6285wnmisgzyc32b220rc4lsqmh4in6n-markdown-grammar-0.0.0+rev=d9287a6/parser
└── queries
   └── markdown
      ├── highlights.scm -> /nix/store/6285wnmisgzyc32b220rc4lsqmh4in6n-markdown-grammar-0.0.0+rev=d9287a6/queries/highlights.scm
      └── injections.scm -> /nix/store/6285wnmisgzyc32b220rc4lsqmh4in6n-markdown-grammar-0.0.0+rev=d9287a6/queries/injections.scm
```
I would appreciate nixpkgs-review from someone, as I have limited internet, unfortunately.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

CC (everyone related to this topic) @MangoIV @BirdeeHub @teto @humemm

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/344849
base-commit: 98ef8c0167c42c661cab33b0d31538f531534710
