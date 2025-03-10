From: "ngn999" <ngn999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: support and enable __structuredAttrs in elisp build helpers
Date: Mon, 10 Mar 2025 17:15:19 +0000
Message-ID: <387193.c2711295152@nixpkgs.nixlore.dev>
In-Reply-To: <387193@nixpkgs.nixlore.dev>
References: <387193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387193#issuecomment-2711295152
X-GitHub-Login: ngn999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Install eamcs-overlay: https://github.com/nix-community/emacs-overlay
2. Configure Emacs in flake.nix
```nix
environment.systemPackages = [
  (
    pkgs.emacsWithPackagesFromUsePackage {
      config = ./emacs/init.el;
      defaultInitFile = true;
      alwaysEnsure = false;
      alwaysTangle = true;
      extraEmacsPackages =
	epkgs: with epkgs; [
          treesit-grammars.with-all-grammars
	];
    };
  )
];
```
3. ./emacs/init.el
```elisp
(use-package magit
  :ensure t
  :config
  (setq-default magit-diff-refine-hunk 'all)
```

Edit: The Emacs package itself doesn't seem to be the issue. This error occurs with pkgs.emacs, pkgs.emacs-unstable, and pkgs.emacs-git.
