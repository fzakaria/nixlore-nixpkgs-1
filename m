From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: enable strictDeps for elisp packages
Date: Tue, 04 Feb 2025 04:10:19 +0000
Message-ID: <379256.rc1940453651@nixpkgs.nixlore.dev>
In-Reply-To: <379256@nixpkgs.nixlore.dev>
References: <379256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379256#discussion_r1940453651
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

Should we add `emacs` to `buildInputs` by default since it is needed if an elisp package builds a dynamic module.
