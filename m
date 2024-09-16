From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.textual: 0.72.0 -> 0.79.0
Date: Mon, 16 Sep 2024 13:18:27 +0000
Message-ID: <333360.rc1761131845@nixpkgs.nixlore.dev>
In-Reply-To: <333360.rc1752925674@nixpkgs.nixlore.dev>
References: <333360@nixpkgs.nixlore.dev> <333360.rc1752925674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333360#discussion_r1761131845
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -41,13 +44,13 @@ buildPythonPackage rec {
>    optional-dependencies = {
>      syntax = [
>        tree-sitter
> -      tree-sitter-languages
> -    ];
> +    ] ++ lib.optionals (tree-sitter-languages.meta.broken) [ tree-sitter-languages ];

Good catch
