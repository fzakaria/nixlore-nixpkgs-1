From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.codeium: init at 1.6.13
Date: Thu, 04 Jan 2024 05:07:45 +0000
Message-ID: <278201.rc1441301238@nixpkgs.nixlore.dev>
In-Reply-To: <278201.patch.4a703f1081fd@nixpkgs.nixlore.dev>
References: <278201@nixpkgs.nixlore.dev> <278201.patch.4a703f1081fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278201#discussion_r1441301238
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
> @@ -0,0 +1,28 @@
> +{ trivialBuild, fetchFromGitHub, pkgs, lib, }:
> +trivialBuild {

Please use `melpBuild` or `elpaBuild`.

Packages built by `trivialBuild` will not be activated[1][2] by Emacs's builtin package manager `package.el` when Emacs starts.  So some issues occur:
- autoloaded commands does not work out-of-the-box: you have to call `(require 'foo-autoloads)` first before calling an autoloaded command
- info manual does not show in `C-h i`

Maybe this issue of `trivialBuild` should be documented somewhere? @adisbladis @AndersonTorres 

[1]: its package dir is [not searched](https://github.com/emacs-mirror/emacs/blob/310ed338c195c755b11e0c62bde9629797b644c8/lisp/emacs-lisp/package.el#L738) by Emacs
[2]: it does not contain a [foo-pkg.el](https://github.com/emacs-mirror/emacs/blob/310ed338c195c755b11e0c62bde9629797b644c8/lisp/emacs-lisp/package.el#L717) file
