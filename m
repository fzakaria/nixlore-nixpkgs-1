From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 20 Mar 2025 17:22:11 +0000
Message-ID: <391520.rc2006121807@nixpkgs.nixlore.dev>
In-Reply-To: <391520.rc2005983385@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.rc2005983385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2006121807
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
> @@ -96,7 +117,7 @@ def fetchRepo() -> None:
>              "outputDir": outputDir,
>              "nixRepoAttrName": nixRepoAttrName,
>          }:
> -            token: str | None = os.environ.get("GITHUB_TOKEN", None)
> +            token: str | None = os.environ.get("NIXPKGS_GITHUB_TOKEN", None)

The only occurrence is on master, where it explains how to use the script: https://github.com/NixOS/nixpkgs/blob/d1ff9abb5ce634284f78ecebbf4cb622bc866817/pkgs/development/tools/parsing/tree-sitter/default.nix#L29

The comment refers to `NIXPKGS_GITHUB_TOKEN`, while the script uses `GITHUB_TOKEN`, which is misleading. This change is necessary to make the comment useful. I’m fine with either name, but I felt prefixing it with `NIXPKGS_` was clearer.
