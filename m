From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.consult-gh: 1.0-unstable-2024-08-11 -> 20240824.2055 (Use from MELPA)
Date: Tue, 27 Aug 2024 06:00:47 +0000
Message-ID: <337635.rc1732179639@nixpkgs.nixlore.dev>
In-Reply-To: <337635.patch.9382b96b1b7a@nixpkgs.nixlore.dev>
References: <337635@nixpkgs.nixlore.dev> <337635.patch.9382b96b1b7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337635#discussion_r1732179639
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -174,6 +174,10 @@ let
>          # upstream issue: missing package version
>          cmake-mode = dontConfigure super.cmake-mode;
>  
> +        consult-gh = super.consult-gh.overrideAttrs(old: {
> +          propagatedUserEnvPkgs = old.propagatedUserEnvPkgs or [ ] ++ [ pkgs.gh ];

not sure if `meta.maintainers` should be kept  cc @AndersonTorres
