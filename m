From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Sat, 31 Aug 2024 09:11:44 +0000
Message-ID: <338010.rc1739644218@nixpkgs.nixlore.dev>
In-Reply-To: <338010@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1739644218
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0000-cask-clidir.diff b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0000-cask-clidir.diff
> @@ -0,0 +1,24 @@
> [...]
> +-			SRCDIR__=$($READLINK -f "$CASK")
> +-		else
> +-			SRCDIR__=$(python -c "import os, sys; print(os.path.realpath(sys.argv[1]))" "$CASK")
> +-		fi
> +-		SRCDIR_=$(dirname "$SRCDIR__")
> +-		SRCDIR=$(dirname "$SRCDIR_")
> +-		"$EMACS" -Q --script "$SRCDIR/cask-cli.el" -- $subcommand "$@"
> ++		"$EMACS" -Q --script "@CASK_CLIDIR@/cask-cli.el" -- $subcommand "$@"

Upper case does not work for `substituteAll`.

```suggestion
+		"$EMACS" -Q --script "@cask_clidir@/cask-cli.el" -- $subcommand "$@"
```

Maybe `lispdir` is a better name.
