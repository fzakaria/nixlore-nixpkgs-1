From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.fromSource`: init
Date: Fri, 10 Nov 2023 18:48:16 +0000
Message-ID: <261732.rc1389770161@nixpkgs.nixlore.dev>
In-Reply-To: <261732.rc1385812312@nixpkgs.nixlore.dev>
References: <261732@nixpkgs.nixlore.dev> <261732.rc1385812312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261732#discussion_r1389770161
X-GitHub-Login: roberth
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

That's an unfortunate name to have to inherit, but you've found a good solution.
