From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.color-theme-solarized: remove color-theme dependency
Date: Thu, 25 Jul 2024 03:39:41 +0000
Message-ID: <329806.c2249300461@nixpkgs.nixlore.dev>
In-Reply-To: <329806@nixpkgs.nixlore.dev>
References: <329806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329806#issuecomment-2249300461
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to do native compilation for `solarized-definitions.el`, seems like an upstream issue:
```
Error: error ("/nix/store/gg7dc894x09g0l84mayafpacb2fn2nj4-emacs-color-theme-solarized-0-unstable-2023-02-09/share/emacs/site-lisp/elpa/color-theme-solarized-20230209.0/solarized-definitions.el" "Optimizer error: too much on the stack")
  mapbacktrace(#f(compiled-function (evald func args flags) #<bytecode -0xe46db5d2510e41>))
  debug-early-backtrace()
  debug-early(error (error "/nix/store/gg7dc894x09g0l84mayafpacb2fn2nj4-emacs-color-theme-solarized-0-unstable-2023-02-09/share/emacs/site-lisp/elpa/color-theme-solarized-20230209.0/solarized-definitions.el" "Optimizer error: too much on the stack"))
  signal(error ("/nix/store/gg7dc894x09g0l84mayafpacb2fn2nj4-emacs-color-theme-solarized-0-unstable-2023-02-09/share/emacs/site-lisp/elpa/color-theme-solarized-20230209.0/solarized-definitions.el" "Optimizer error: too much on the stack"))
  comp--native-compile("/nix/store/gg7dc894x09g0l84mayafpacb2fn2nj4-emacs-color-theme-solarized-0-unstable-2023-02-09/share/emacs/site-lisp/elpa/color-theme-solarized-20230209.0/solarized-definitions.el")
  batch-native-compile()
  command-line-1(("--eval" "(setq large-file-warning-threshold nil)" "-f" "batch-native-compile" "/nix/store/gg7dc894x09g0l84mayafpacb2fn2nj4-emacs-color-theme-solarized-0-unstable-2023-02-09/share/emacs/site-lisp/elpa/color-theme-solarized-20230209.0/solarized-definitions.el"))
  command-line()
  normal-top-level()
/nix/store/gg7dc894x09g0l84mayafpacb2fn2nj4-emacs-color-theme-solarized-0-unstable-2023-02-09/share/emacs/site-lisp/elpa/color-theme-solarized-20230209.0/solarized-definitions.el: "Optimizer error: too much on the stack"
```
EDIT: this is an regression from https://github.com/NixOS/nixpkgs/pull/329648 and is not in the scope of this PR
