From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Mon, 02 Sep 2024 02:57:06 +0000
Message-ID: <338010.rc1740275589@nixpkgs.nixlore.dev>
In-Reply-To: <338010.rc1739644903@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.rc1739644903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1740275589
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -1,30 +1,48 @@
> [...]
>    };
>  
> -  doCheck = true;
> +  patches = [
> +    substituteAll {
> +      source = ./0000-cask-clidir.diff;
> +      CASK_CLIDIR = "$out/share/emacs/site-lisp/elpa/cask-${version}";
> +    }

I think `substituteAllInPlace` is more akin to what I want to do here.
