From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: enable strictDeps for elisp packages
Date: Tue, 04 Feb 2025 16:23:52 +0000
Message-ID: <379256.rc1941500705@nixpkgs.nixlore.dev>
In-Reply-To: <379256.rc1940453651@nixpkgs.nixlore.dev>
References: <379256@nixpkgs.nixlore.dev> <379256.rc1940453651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379256#discussion_r1941500705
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

Hmm good question - I'd lean towards no. I think it's better to be explicit if not every emacs package uses it as a build input.

Although... stdenv _does_ ship libc as a default build input. I still think that case is different though because if you're going to be building a C application, you're always going to link to libc (otherwise you'd use `stdenvNoCC`).
