From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] emacsPackages: fix build for a few hundred packages
Date: Wed, 23 Oct 2024 18:31:20 +0000
Message-ID: <343925.rc1813331419@nixpkgs.nixlore.dev>
In-Reply-To: <343925.patch.207d89c1e7f0@nixpkgs.nixlore.dev>
References: <343925@nixpkgs.nixlore.dev> <343925.patch.207d89c1e7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343925#discussion_r1813331419
X-GitHub-Login: MatrixManAtYrService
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

I[ reported a bug to the symex maintainer](https://github.com/drym-org/symex.el/issues/148#issuecomment-2431312021), but it turns out that they couldn't replicate it.  We managed to fix it anyhow.

I'm not saying that this particular commit is problematic, I just needed something symex-specific to link to. My theory is that the underlying error--which this ignores--was recently fixed.  If I'm right about this, then the next time we update these packages this error might no longer show up. 🤞
