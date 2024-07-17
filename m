From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.ligo-mode: clean
Date: Wed, 17 Jul 2024 15:47:15 +0000
Message-ID: <327909.rc1681289969@nixpkgs.nixlore.dev>
In-Reply-To: <327909.patch.dd8627a3eac5@nixpkgs.nixlore.dev>
References: <327909@nixpkgs.nixlore.dev> <327909.patch.dd8627a3eac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327909#discussion_r1681289969
X-GitHub-Login: AndersonTorres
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

Saving a suggestion for the backlog:z

Maybe we should convert this to a list of strings, like

```nix
  files = [
    "tools/emacs/ligo-mode.el"
  ];
```

that are converted after to the Elisp equivalent

```lisp
  :files ("tools/emacs/ligo-mode.el")
```

inside that recipe?
