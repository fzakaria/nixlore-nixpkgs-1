From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacs: disable native compilation on Darwin"
Date: Tue, 08 Jul 2025 14:27:26 +0000
Message-ID: <423403.c3049192057@nixpkgs.nixlore.dev>
In-Reply-To: <423403@nixpkgs.nixlore.dev>
References: <423403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423403#issuecomment-3049192057
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The emacs resulting from nixpkgs-review looks good to me.  A few packages failed to build, but they also fail to build on `main`, so it is a mystery.  Could be related to sandboxing?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423403`
Commit: `baa87a0cea5b015f801072a77afb714523a31fd2`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- cedille
- mozart2

  :x: 3 packages failed to build:

- framac
- macvim
- vimacs

  :white_check_mark: 55 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- agda
- auctex
- auctex.tex
- cflow
- cscope
- easycrypt
- emacs
- emacs-gtk
- emacs-lsp-booster
- emacs-macport
- emacs-nox
- emacs-pgtk
- lbdb
- lieer
- lieer.dist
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
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- ocamlPackages.lambdapi
- pycflow2dot (python313Packages.pycflow2dot)
- pycflow2dot.dist (python313Packages.pycflow2dot.dist)
- python312Packages.notmuch
- python312Packages.notmuch.dist
- python312Packages.notmuch2
- python312Packages.notmuch2.dist
- python312Packages.pycflow2dot
- python312Packages.pycflow2dot.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- rtags
- trexio
- trexio.dev
- tuntox
- vimPlugins.vim-agda
- why3
- why3.dev

---

Error logs: `aarch64-darwin`

framac
<pre>Done: 99% (14835/14871, 36 left) (jobs: 8)

Done: 99% (14841/14871, 30 left) (jobs: 8)

Done: 99% (14848/14871, 23 left) (jobs: 7)

Done: 99% (14852/14871, 19 left) (jobs: 6)

Done: 99% (14854/14871, 17 left) (jobs: 5)

Done: 99% (14856/14871, 15 left) (jobs: 4)

Done: 99% (14863/14871, 8 left) (jobs: 3)

Done: 99% (14866/14871, 5 left) (jobs: 2)

Done: 99% (14868/14871, 3 left) (jobs: 1)

Installing Frama-C to /nix/store/7mfclksyq1pg9va1vyka2pqch97divwp-frama-c-30.0
 Copying and relocating files...make: *** [share/Makefile.installation:82: install] Error 1</pre>

macvim
<pre>checking for perl... /nix/store/gsgrv076sl8gkq6pmr8q3x77kk41ygbw-perl-5.40.0/bin/perl
checking Perl version... OK
checking --with-xsubpp path... /nix/store/gsgrv076sl8gkq6pmr8q3x77kk41ygbw-perl-5.40.0/lib/perl5/5.40.0/ExtUtils/xsubpp
checking if compile and link flags for Perl are sane... yes
checking --enable-pythoninterp argument... no
checking --enable-python3interp argument... dynamic
checking --with-python3-command argument... /nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/bin/python3
checking Python version... 3.13
checking Python is 3.0 or better... yep
checking --with-python3-stable-abi argument... no
checking Python's abiflags...
checking Python's install prefix... /nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4
checking Python's execution prefix... /nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4
checking Python's include path... /nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/include/python3.13
checking Python's include path... /nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/include/python3.13
checking Python's configuration directory... /nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/config-3.13-darwin
checking Python3's dll name... libpython3.13.dylib
checking if -pthread should be used... no
checking if compile and link flags for Python 3 are sane... no: PYTHON3 DISABLED
configure: error: could not configure python3</pre>
