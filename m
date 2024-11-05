From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.org-xlatex: mark as broken without xwidgets
Date: Tue, 05 Nov 2024 17:35:21 +0000
Message-ID: <353758.rc1829760733@nixpkgs.nixlore.dev>
In-Reply-To: <353758.rc1829733303@nixpkgs.nixlore.dev>
References: <353758@nixpkgs.nixlore.dev> <353758.rc1829733303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353758#discussion_r1829760733
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -1381,6 +1381,13 @@ let
>          # TODO report to upstream
>          org-kindle = addPackageRequires super.org-kindle [ self.dash ];
>  
> +        # Requires xwidgets compiled into emacs, so mark this package
> +        # as broken if emacs hasn't been compiled with the flag.
> +        org-xlatex =
> +          if self.emacs.passthru.withXwidgets

Addressed in [408bb50](https://github.com/NixOS/nixpkgs/pull/353758/commits/408bb50eb1f0a0404a4b325cef9b4a6e1781d8a3)
