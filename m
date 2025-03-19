From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Wed, 19 Mar 2025 12:57:03 +0000
Message-ID: <316668.rc2003268031@nixpkgs.nixlore.dev>
In-Reply-To: <316668.rc1676963987@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev> <316668.rc1676963987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#discussion_r2003268031
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -254,6 +254,62 @@ let
> [...]
> +
> +  # repoRevToNameFull : (URL | Path | String) -> (String | Integer | null) -> (String | null) -> String
> +  #
> +  # See `repoRevToName` below.
> +  repoRevToNameFull = repo_: rev_: suffix_:
> +    let
> +      repo = urlToName repo_;
> +      rev = if rev_ != null then "-${shortRev rev_}" else "";

Well, yes, but this is **a good default** which covers 99.99% of nixpkgs without any changes to specific packages needed. A packages that needs something else will just set `src.name` to something else.
