From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.textual: 0.72.0 -> 0.79.0
Date: Thu, 22 Aug 2024 14:17:57 +0000
Message-ID: <333360.rc1727151318@nixpkgs.nixlore.dev>
In-Reply-To: <333360.rc1719165635@nixpkgs.nixlore.dev>
References: <333360@nixpkgs.nixlore.dev> <333360.rc1719165635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333360#discussion_r1727151318
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -39,15 +40,13 @@ buildPythonPackage rec {
>    ] ++ markdown-it-py.optional-dependencies.plugins ++ markdown-it-py.optional-dependencies.linkify;
>  
>    optional-dependencies = {
> -    syntax = [
> -      tree-sitter
> -      tree-sitter-languages
> -    ];
> +    syntax = [ tree-sitter ] ++ lib.optionals (pythonOlder "3.12") [ tree-sitter-languages ];

Nice. Much cleaner solution.
