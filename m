From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] emacsPackages: fix build for a few hundred packages
Date: Thu, 24 Oct 2024 04:12:33 +0000
Message-ID: <343925.rc1814217650@nixpkgs.nixlore.dev>
In-Reply-To: <343925.rc1813331419@nixpkgs.nixlore.dev>
References: <343925@nixpkgs.nixlore.dev> <343925.rc1813331419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343925#discussion_r1814217650
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -718,6 +733,812 @@ let
> [...]
> +
> +        # https://github.com/brianc/jade-mode/issues/73
> +        stylus-mode = addPackageRequires super.stylus-mode [ self.sws-mode ];
> +
> +        # missing optional dependencies
> +        suggest = addPackageRequires super.suggest [ self.shut-up ];
> +
> +        symex = ignoreCompilationError super.symex; # elisp error

> My theory is that the underlying error--which this ignores--was recently fixed.

I do not think so.  Many errors reported in https://github.com/drym-org/symex.el/issues/130 are in the build [log].  Those errors are not specific to nix and should be fixed upstream. 

[log]: https://hydra.nixos.org/build/273770270/nixlog/1
