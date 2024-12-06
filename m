From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Fri, 06 Dec 2024 23:33:03 +0000
Message-ID: <320783.rc1874121003@nixpkgs.nixlore.dev>
In-Reply-To: <320783.r2486110028@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.r2486110028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1874121003
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -60,6 +60,7 @@ let
>            src = grammar.src or (fetchGrammar grammar);
>            location = grammar.location or null;
>            generate = grammar.generate or false;
> +          isBroken = builtins.hasAttr "isBroken" grammar && grammar.isBroken || false;

Why not
```suggestion
          isBroken = grammar ? isBroken && grammar.isBroken;
```
?
