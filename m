From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Mon, 02 Sep 2024 04:06:17 +0000
Message-ID: <338010.rc1740300896@nixpkgs.nixlore.dev>
In-Reply-To: <338010.rc1739644300@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.rc1739644300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1740300896
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -1,30 +1,48 @@
> [...]
> +in
> +melpaBuild {
> +  pname = "cask";
> +  inherit version;
>  
>    src = fetchFromGitHub {
> +    pname = "cask-source";
> +    inherit version;

So it is only used for development?  What about not including it in the final expression?

BTW, there is only one hash for this package.  It would not be confusing if you build this package alone for development, right?
