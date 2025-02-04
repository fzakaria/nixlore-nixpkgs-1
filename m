From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: enable strictDeps for elisp packages
Date: Tue, 04 Feb 2025 16:39:53 +0000
Message-ID: <379256.rc1941528201@nixpkgs.nixlore.dev>
In-Reply-To: <379256.rc1940453651@nixpkgs.nixlore.dev>
References: <379256@nixpkgs.nixlore.dev> <379256.rc1940453651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379256#discussion_r1941528201
X-GitHub-Login: kira-bruneau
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

I'm also kind of surprised these dynamic modules explicitly need to link to emacs, since it will already have the symbols it needs loaded when it gets dlopen'd from emacs.

Maybe there's some way we loosen that requirement? (since it's redundant)
