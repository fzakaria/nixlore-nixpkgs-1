From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 20 Mar 2025 18:14:00 +0000
Message-ID: <391520.rc2006201480@nixpkgs.nixlore.dev>
In-Reply-To: <391520.rc2005983385@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.rc2005983385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2006201480
X-GitHub-Login: khaneliman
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

Yeah, we should update the comment instead, though. There's no reason to have a unique environment variable for this one updater when the entirety of nixpkgs uses the `GITHUB_TOKEN` variable. It's also what other apps look for since it's the variable recommended by github https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/controlling-permissions-for-github_token
