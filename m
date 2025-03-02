From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: mark version < 30 as insecure and tell users to use emacs30
Date: Sun, 02 Mar 2025 10:45:36 +0000
Message-ID: <386174.c2692670629@nixpkgs.nixlore.dev>
In-Reply-To: <386174@nixpkgs.nixlore.dev>
References: <386174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386174#issuecomment-2692670629
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this broke every single package that depends on the `emacs` alias, like `xdp-tools`, and probably more.

Yes, packages having `emacs`, `emacs-nox` or `emacs-gtk` in their dependency closure are transitively insecure.  This is not a good user experience.

Here is the list of 75 those packages (emacs and emacs lisp packages are not included below):

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- agda
- alot
- alot.dist
- astroid
- auctex
- auctex.tex
- cflow
- cscope
- easycrypt
- emacs-lsp-booster
- emacspeak
- framac
- i3status-rust
- idutils
- knot-dns
- knot-dns.bin
- knot-dns.dev
- knot-resolver
- knot-resolver.dev
- lbdb
- lieer
- lieer.dist
- mozart2
- mozart2-binary
- mu
- mu.mu4e
- muchsync
- mujmap
- neomutt
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim ,vimPlugins.notmuch-vim.bindingconfig ,vimPlugins.notmuch-vim.emacs ,vimPlugins.notmuch-vim.info ,vimPlugins.notmuch-vim.man ,vimPlugins.notmuch-vim.vim)
- ocamlPackages.lambdapi
- ovn
- prometheus-knot-exporter
- prometheus-knot-exporter.dist
- pycflow2dot (python312Packages.pycflow2dot)
- pycflow2dot.dist (python312Packages.pycflow2dot.dist)
- python312Packages.libknot
- python312Packages.libknot.dist
- python312Packages.notmuch
- python312Packages.notmuch.dist
- python312Packages.notmuch2
- python312Packages.notmuch2.dist
- python313Packages.libknot
- python313Packages.libknot.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- python313Packages.pycflow2dot
- python313Packages.pycflow2dot.dist
- rtags
- supercollider_scel
- trexio
- trexio.dev
- tuntox
- vimPlugins.vim-agda
- why3
- why3.dev
- xdp-tools
- xdp-tools.lib

---

I proposed https://github.com/NixOS/nixpkgs/pull/386348 as a workaround.  To avoid `staging`, it lets hydra not build Emacs lisp packages, which may have a smaller impact than this PR.

BTW, since hydra evaluator now runs on a more powerful hardware, are 6347 small Emacs lisp packages still considered "massive rebuilds"?  CC @vcunat @hexa
