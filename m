From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Tue, 03 Sep 2024 06:11:59 +0000
Message-ID: <338010.rc1741481027@nixpkgs.nixlore.dev>
In-Reply-To: <338010.rc1739644300@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.rc1739644300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1741481027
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

I would say what you want is basically https://github.com/NixOS/rfcs/pull/171.  Pros and cons are discussed there.  There must be a reason to not accept that RFC, right?  In addition, I do not find any precedents in the repo in a quick search.  So I slightly against this.

Not a blocker.
