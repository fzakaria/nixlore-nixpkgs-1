From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.textual: 0.72.0 -> 0.79.0
Date: Tue, 10 Sep 2024 23:19:24 +0000
Message-ID: <333360.rc1752925674@nixpkgs.nixlore.dev>
In-Reply-To: <333360.patch.16f21778c9fe@nixpkgs.nixlore.dev>
References: <333360@nixpkgs.nixlore.dev> <333360.patch.16f21778c9fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333360#discussion_r1752925674
X-GitHub-Login: pbsds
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

```suggestion
    ] ++ lib.optionals (!tree-sitter-languages.meta.broken) [ tree-sitter-languages ];
```
