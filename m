From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Thu, 30 Jan 2025 11:52:30 +0000
Message-ID: <377785.c2624282464@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2624282464
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zeuner I'm having some issues with the process you have introduced in #277789. Running the `unroll-src` script fails with:
> 
> ```
> ❮ ./result 2.6.0
> {
>   version,
>   fetchFromGitLab,
>   fetchFromGitHub,
>   runCommand,
> }:
> assert version == "2.6.0";
> Loading required package: processx
> Loading required package: jsonlite
> Loading required package: stringr
> Loading required package: plyr
> Loading required package: dplyr
> 
> Attaching package: ‘dplyr’
> 
> The following objects are masked from ‘package:plyr’:
> 
>     arrange, count, desc, failwith, id, mutate, rename, summarise,
>     summarize
> 
> The following objects are masked from ‘package:stats’:
> 
>     filter, lag
> 
> The following objects are masked from ‘package:base’:
> 
>     intersect, setdiff, setequal, union
> 
> Error in `str_match()`:
> ! `pattern` must be a regular expression.
> Backtrace:
>     ▆
>  1. └─global add_missing_submodules()
>  2.   └─global repo_submodules(fetched)
>  3.     └─stringr::str_match(trimmed, "")
>  4.       └─cli::cli_abort("`pattern` must be a regular expression.")
>  5.         └─rlang::abort(...)
> Execution halted
> 
> # Update using: unroll-src [version]
> ```

I think it will work using the latest `git-unroll`, updated in https://github.com/NixOS/nixpkgs/pull/377956
