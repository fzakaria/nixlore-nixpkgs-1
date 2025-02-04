From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: enable strictDeps for elisp packages
Date: Tue, 04 Feb 2025 23:21:05 +0000
Message-ID: <379256.rc1942028425@nixpkgs.nixlore.dev>
In-Reply-To: <379256.rc1940453651@nixpkgs.nixlore.dev>
References: <379256@nixpkgs.nixlore.dev> <379256.rc1940453651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379256#discussion_r1942028425
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lua/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lua/default.nix
> @@ -24,7 +25,10 @@ melpaBuild {
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ lua ];
> +  buildInputs = [
> +    emacs
> +    lua
> +  ];

A header file of Emacs, `emacs-module
h`, is [needed](https://www.gnu.org/software/emacs/manual/html_node/elisp/Module-Initialization.html) to build the dynamic module.  The module is not linked to Emacs.

---

I am now slightly for adding Emacs to buildInputs by default because I see no harm doing so.
