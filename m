From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.fromSource`: init
Date: Wed, 08 Nov 2023 20:22:40 +0000
Message-ID: <261732.rc1387159954@nixpkgs.nixlore.dev>
In-Reply-To: <261732.rc1385812312@nixpkgs.nixlore.dev>
References: <261732@nixpkgs.nixlore.dev> <261732.rc1385812312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261732#discussion_r1387159954
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -461,6 +461,44 @@ rec {
>      else
>        nonEmpty;
>  
> +  # Turn a builtins.filterSource-based source filter on a root path into a file set containing only files included by the filter
> +  # Type: Path -> (String -> String -> Bool) -> fileset
> +  _fromSource = root: filter:

`predicate` makes it a bit harder to understand, because it's really the `filter` argument to `builtins.path`/`builtins.filterSource`.

I now changed this to `sourceFilter` though, which both gets across that it's the source filter, and that it's not the same as `lib.filter`.
