From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.52.1 -> 0.53.0
Date: Fri, 07 Jun 2024 04:50:54 +0000
Message-ID: <317873.c2153975336@nixpkgs.nixlore.dev>
In-Reply-To: <317873@nixpkgs.nixlore.dev>
References: <317873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317873#issuecomment-2153975336
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 317873` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- fontpreview

  8 packages failed to build:

- python311Packages.iterfzf
- python311Packages.iterfzf.dist
- python311Packages.typer-shell
- python311Packages.typer-shell.dist
- python312Packages.iterfzf
- python312Packages.iterfzf.dist
- python312Packages.typer-shell
- python312Packages.typer-shell.dist

  44 packages built:

- ani-cli
- arsenal
- arsenal.dist
- catcli
- catcli.dist
- dra-cla
- felix-fm
- fzf
- fzf-git-sh
- fzf-zsh
- fzf.man
- gh-f
- gh-notify
- jq-zsh-plugin
- kns
- license-cli
- lunarvim
- mov-cli
- mov-cli.dist
- navi
- python311Packages.pyfzf
- python311Packages.pyfzf.dist
- python312Packages.pyfzf
- python312Packages.pyfzf.dist
- ripgrep-all
- spacevim
- sysz
- tmuxPlugins.extrakto
- tmuxPlugins.fuzzback
- tmuxPlugins.session-wizard
- tmuxPlugins.tmux-fzf
- unipicker
- vimPlugins.fzf-hoogle-vim
- vimPlugins.fzf-vim
- vimPlugins.fzfWrapper
- vimPlugins.telescope-zoxide
- vimPlugins.vim-fzf-coauthorship
- vimPlugins.vim-zettel
- vimPlugins.zoxide-vim
- xmloscopy
- yazi
- ytfzf
- zoxide
- zsh-forgit

Anyone have an idea what could cause building iterfzf to fail with:
`AssertionError: 'Vanilla' != None`
```
error: builder for '/nix/store/z9r03bwkpzp39bcry7xjm3x86l6nwcsj-python3.11-iterfzf-1.4.0.51.
0.drv' failed with exit code 1;
       last 10 log lines:
       > >       self.assertEqual("Vanilla", choice)
       > E       AssertionError: 'Vanilla' != None
       >
       > iterfzf/test_iterfzf.py:20: AssertionError
       > ----------------------------- Captured stderr call -----------------------------
       > failed to open /dev/tty
       > =========================== short test summary info ============================
       > FAILED iterfzf/test_iterfzf.py::IterFzfTest::test_select_one - AssertionError: 'Van
illa' != None
       > ======================= 1 failed, 2 deselected in 0.32s ========================
       > /nix/store/q2sr9a4likgf0c0ib3zxxy63vr0dr0w9-stdenv-darwin/setup: line 1588: pop_var
_context: head of shell_variables not a function context
       For full logs, run 'nix-store -l /nix/store/z9r03bwkpzp39bcry7xjm3x86l6nwcsj-python3.
11-iterfzf-1.4.0.51.0.drv'.
error: 1 dependencies of derivation '/nix/store/gvxjsxzrfg4zzwm1fg9i9zwgdj84mchd-python3.11-
typer-shell-0.1.9.drv' failed to build
error: builder for '/nix/store/8bac421y8w606ylicbz0w8wi8j6pk3jv-python3.12-iterfzf-1.4.0.51.
0.drv' failed with exit code 1;
       last 10 log lines:
       > >       self.assertEqual("Vanilla", choice)
       > E       AssertionError: 'Vanilla' != None
       >
       > iterfzf/test_iterfzf.py:20: AssertionError
       > ----------------------------- Captured stderr call -----------------------------
       > failed to open /dev/tty
       > =========================== short test summary info ============================
       > FAILED iterfzf/test_iterfzf.py::IterFzfTest::test_select_one - AssertionError: 'Van
illa' != None
       > ======================= 1 failed, 2 deselected in 0.04s ========================
       > /nix/store/q2sr9a4likgf0c0ib3zxxy63vr0dr0w9-stdenv-darwin/setup: line 1588: pop_var
_context: head of shell_variables not a function context
       For full logs, run 'nix-store -l /nix/store/8bac421y8w606ylicbz0w8wi8j6pk3jv-python3.
12-iterfzf-1.4.0.51.0.drv'.
error: 1 dependencies of derivation '/nix/store/pm3bila9j72a56j8na6i4p7igifpyisz-python3.12-
typer-shell-0.1.9.drv' failed to build
error: 4 dependencies of derivation '/nix/store/a3i8qaf5aps428way9cwggi471gvgn4r-env.drv' fa
iled to build
error: 1 dependencies of derivation '/nix/store/6vf5744cwi9czxngvf9hbnlf7h0frbjz-review-shel
l.drv' failed to build
```
