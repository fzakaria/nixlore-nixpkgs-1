From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.ligo-mode: clean
Date: Wed, 17 Jul 2024 15:51:23 +0000
Message-ID: <327909.rc1681298006@nixpkgs.nixlore.dev>
In-Reply-To: <327909.rc1681289969@nixpkgs.nixlore.dev>
References: <327909@nixpkgs.nixlore.dev> <327909.rc1681289969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327909#discussion_r1681298006
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix
> @@ -1,36 +1,22 @@
> [...]
> -  checkInputs = [ ];
> -
> -  recipe = writeText "recipe" ''
> -    (ligo-mode :fetcher gitlab
> -               :repo "ligolang/ligo"
> -               :files ("tools/emacs/ligo-mode.el"))
> -  '';
> +  files = ''("tools/emacs/ligo-mode.el")'';

`:files` can also have non-string elements such as `:defaults`, `(TARGET-DIR SOURCE-PATH ...)` and `(:exclude SOURCE-PATH ...)`.  I would say the current implementation is good enough.
