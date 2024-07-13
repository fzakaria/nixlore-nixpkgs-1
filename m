From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Sat, 13 Jul 2024 22:32:50 +0000
Message-ID: <316668.rc1676963987@nixpkgs.nixlore.dev>
In-Reply-To: <316668.patch.7c8a4efb688b@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev> <316668.patch.7c8a4efb688b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#discussion_r1676963987
X-GitHub-Login: philiptaron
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

This call to `shortRev` looks like the odd man out of this function. Shouldn't the caller (which knows whether it's a Git repository or not, among other details) be in charge of deciding whether to short-rev or not?
