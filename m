From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Wed, 19 Mar 2025 12:54:15 +0000
Message-ID: <316668.rc2003263113@nixpkgs.nixlore.dev>
In-Reply-To: <316668.rc1676960773@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev> <316668.rc1676960773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#discussion_r2003263113
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -254,6 +254,62 @@ let
>        outPath = builtins.path { inherit filter name; path = origSrc; };
>      };
>  
> +  # urlToName : (URL | Path | String) -> String

Well, with #49862 applied, whole of `nixpkgs` is a set of tests for this, kind of.

I would not be against adding them in the future, but adding them now, when the default format is likely to change after (if ever) this gets into master and people start using it, would just ossify these specific decisions. And they are pretty random.
