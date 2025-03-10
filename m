From: "ngn999" <ngn999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: support and enable __structuredAttrs in elisp build helpers
Date: Mon, 10 Mar 2025 16:54:16 +0000
Message-ID: <387193.c2711237710@nixpkgs.nixlore.dev>
In-Reply-To: <387193@nixpkgs.nixlore.dev>
References: <387193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387193#issuecomment-2711237710
X-GitHub-Login: ngn999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a recent update(nix flake update), my Emacs configuration is failing to load. I'm getting errors indicating missing dependencies for several packages:

> Loading /nix/store/7ad3rrwnr9m9z6gbr2c9nakq7yqks4gc-emacs-30.1/share/emacs/site-lisp/site-start (native compiled elisp)...done
Unable to activate package ‘solidity-flycheck’.
Required package ‘flycheck-32snapshot’ is unavailable
Unable to activate package ‘alert’.
Required package ‘gntp-0.1’ is unavailable
Unable to activate package ‘pomidor’.
Required package ‘alert-1.2’ is unavailable
Unable to activate package ‘alert’.
Required package ‘gntp-0.1’ is unavailable
Unable to activate package ‘org-pomodoro’.
Required package ‘alert-0.5.10’ is unavailable
Unable to activate package ‘magit-todos’.
Required package ‘f-0.17.2’ is unavailable
Unable to activate package ‘magit’.
Required package ‘llama-0.6.1’ is unavailable
Unable to activate package ‘alert’.
Required package ‘gntp-0.1’ is unavailable

In the latest nixpkgs-unstable, `use-package` in Emacs-overlay ignore all dependcies?

My configuration:
```nix
              emacsPkg = pkgs.emacsWithPackagesFromUsePackage {
                config = ./emacs/init.el;
                defaultInitFile = true;
                package = pkgs.emacs-unstable.override {
                  withNativeCompilation = false;
                };
                alwaysEnsure = false;
                alwaysTangle = true;
                extraEmacsPackages =
                  epkgs: with epkgs; [
                    treesit-grammars.with-all-grammars
                  ];
              };
```
```elisp
;; Magit additional configurations
(use-package magit
  :ensure t
  :bind (:map magit-status-mode-map
              ("C-M-<up>" . magit-section-up))
  :config
  (when *is-a-mac*
    (add-hook 'magit-mode-hook (lambda () (local-unset-key [(meta h)])))))
```
Those errors was gone after I pin nixpkgs to a3982961cf12700673c4c8e81b62a130144dc027
