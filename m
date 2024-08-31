From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Sat, 31 Aug 2024 09:12:11 +0000
Message-ID: <338010.rc1739644300@nixpkgs.nixlore.dev>
In-Reply-To: <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1739644300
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

I am not sure about this change.  This is similar to https://github.com/NixOS/rfcs/pull/171, right?  I do not follow that RFC, but since it is closed, I guess we should not set `pname` and `version` here.
