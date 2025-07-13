From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual example for building Emacs with packages does not build
Date: Sun, 13 Jul 2025 12:01:46 +0000
Message-ID: <424472.c3067005288@nixpkgs.nixlore.dev>
In-Reply-To: <424472@nixpkgs.nixlore.dev>
References: <424472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424472#issuecomment-3067005288
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess that `melpaPackages` just contains a subset of MELPA packages

No.  `melpaPackages` contains all packages that are currently[^1] on MELPA.

> How would I go about getting [kdl-mode](https://melpa.org/#/kdl-mode)?

- `epkgs.kdl-mode` (recommended)
- `epkgs.melpaPackages.kdl-mode`

Note that `kdl-mode` was added to MELPA only [recently][2].  If this raises an error, it means your Nixpkgs is not new enough.  It should work on the latest `nixos-unstable` branch.

If you want to use the stable NixOS release (25.05) but do not mind using the latest Emacs lisp packages, you may want to use [emacs-overlay][3].

[^1]: To be precise, it means the time when [recipes-archive-melpa.json][1] is updated.

[1]: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
[2]: https://github.com/melpa/melpa/commits/master/recipes/kdl-mode
[3]: https://github.com/nix-community/emacs-overlay
