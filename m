From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 20 Mar 2025 16:25:51 +0000
Message-ID: <391520.rc2006025208@nixpkgs.nixlore.dev>
In-Reply-To: <391520.rc2005978144@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.rc2005978144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2006025208
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -76,6 +76,7 @@ let
>            src = grammar.src or (fetchGrammar grammar);
>            location = grammar.location or null;
>            generate = grammar.generate or false;
> +          isBroken = grammar ? isBroken && grammar.isBroken;

`isBroken` is always `false` indeed.

```nix
 isBroken = grammar ? isBroken;
 ```
