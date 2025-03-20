From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 20 Mar 2025 17:23:55 +0000
Message-ID: <391520.rc2006124426@nixpkgs.nixlore.dev>
In-Reply-To: <391520.rc2005983385@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.rc2005983385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2006124426
X-GitHub-Login: ambroisie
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

So that's _kind of_ my fault, I mistakenly updated a comment stating it was `GITHUB_TOKEN` to `NIXPKGS_GITHUB_TOKEN` (because I got unthrottled when I used that one). Someone reached out to let me know this code uses `GITHUB_TOKEN` (so I'm not sure why/how I found `NIXPKGS_GITHUB_TOKEN` to be hepful...).
