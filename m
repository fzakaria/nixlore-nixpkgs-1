From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: handle specially-named tree-sitter grammars
Date: Fri, 21 Feb 2025 13:31:45 +0000
Message-ID: <383937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383937
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-------

Recent revisions of Emacs `HEAD` have a new `markdown-ts-mode`. This change allows Emacs to detect the `markdown-inline` grammar; to confirm, notice that on the latest nixpkgs, trying `markdown-ts-mode` will yield:
``` markdown
funcall-interactively: Cannot load language definition: not-found, "/nix/store/10zfcxcjk6f5w0m5va009yddr2m5rqf6-emacs-packages-deps/lib/libtree-sitter-markdown-inline: cannot open shared object file: No such file or directory", "/nix/store/10zfcxcjk6f5w0m5va009yddr2m5rqf6-emacs-packages-deps/lib/libtree-sitter-markdown-inline.0: cannot open shared object file: No such file or directory", "/nix/store/10zfcxcjk6f5w0m5va009yddr2m5rqf6-emacs-packages-deps/lib/libtree-sitter-markdown-inline.0.0: cannot open shared object file: No such file or directory", "/nix/store/10zfcxcjk6f5w0m5va009yddr2m5rqf6-emacs-packages-deps/lib/libtree-sitter-markdown-inline.so: cannot open shared object file: No such file or directory", "/nix/store/10zfcxcjk6f5w0m5va009yddr2m5rqf6-emacs-packages-deps/lib/libtree-sitter-markdown-inline.so.0: cannot open shared object file: No such file or directory", "/nix/store/10zfcxcjk6f5w0m5va009yddr2m5rqf6-emacs-packages-deps/lib/libtree-sitter-markdown-inline.so.0.0: cannot open shared object file: No such file or directory", "/home/brian/.config/emacs/tree-sitter/libtree-sitter-markdown-inline: cannot open shared object file: No such file or directory", "/home/brian/.config/emacs/tree-sitter/libtree-sitter-markdown-inline.0: cannot open shared object file: No such file or directory", "/home/brian/.config/emacs/tree-sitter/libtree-sitter-markdown-inline.0.0: cannot open shared object file: No such file or directory", "/home/brian/.config/emacs/tree-sitter/libtree-sitter-markdown-inline.so: cannot open shared object file: No such file or directory", "/home/brian/.config/emacs/tree-sitter/libtree-sitter-markdown-inline.so.0: cannot open shared object file: No such file or directory", "/home/brian/.config/emacs/tree-sitter/libtree-sitter-markdown-inline.so.0.0: cannot open shared object file: No such file or directory", "libtree-sitter-markdown-inline: cannot open shared object file: No such file or directory", "libtree-sitter-markdown-inline.0: cannot open shared object file: No such file or directory", "libtree-sitter-markdown-inline.0.0: cannot open shared object file: No such file or directory", "libtree-sitter-markdown-inline.so: cannot open shared object file: No such file or directory", "libtree-sitter-markdown-inline.so.0: cannot open shared object file: No such file or directory", "libtree-sitter-markdown-inline.so.0.0: cannot open shared object file: No such file or directory"
```
The underscores seem to be there solely to placate `nvim-treesitter` (46232128d2635dcc1852f1bf163412b695d93ff7).

Fixes #348933.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/383937
base-commit: d84b3a015703cb068abd8f36095521701d1197fe
