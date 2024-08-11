From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.lsp-tree-sitter: 0.0.15 -> 0.0.16
Date: Sun, 11 Aug 2024 04:41:16 +0000
Message-ID: <333617.rc1712906383@nixpkgs.nixlore.dev>
In-Reply-To: <333617.rc1712842909@nixpkgs.nixlore.dev>
References: <333617@nixpkgs.nixlore.dev> <333617.rc1712842909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333617#discussion_r1712906383
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lsp-tree-sitter/default.nix b/pkgs/development/python-modules/lsp-tree-sitter/default.nix
> @@ -14,21 +15,24 @@
> [...]
>  
>    build-system = [
>      setuptools-generate
>      setuptools-scm
> +    pythonRelaxDepsHook
>    ];
>  
> +  pythonRelaxDeps = lib.optionals (lib.versionOlder tree-sitter.version "0.22") [ "tree-sitter" ];

> Can we make it unconditional?

Hmm I'm not sure about this... I think it is good for us to know about such constraints that upstream sets. So for example in a future attempt to update `lsp-tree-sitter`, if `tree-sitter` will have to be updated too, it will tell us so. Also, the fact that `autotools-language-server` works with `lsp-tree-sitter` 0.0.16 is surprising TBH. I was even thinking of changing the `python311`'s `packageOverrides` function in `autotools-language-server` to include this relaxation, and not add it here.
