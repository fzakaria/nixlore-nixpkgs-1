From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Fri, 16 May 2025 19:13:59 +0000
Message-ID: <391544.rc2093560287@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2093546980@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2093546980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2093560287
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
> @@ -137,14 +137,14 @@ def perform_pairwise_tests(before_metrics: dict, after_metrics: dict) -> pd.Data
> [...]
>          exit(0)
>  
> -    # This should never happen, but we're exiting gracefully anyways
> +    # This may happen if the pull request commit does not include #399720 or #404731 yet.
>      if not after_stats.exists():
> -        print("⚠️  Skipping comparison: stats directory missing in current PR evaluation.")
> +        print("⚠️  Skipping comparison: stats directory missing in current PR evaluation. Please make sure to rebase your PR after #404731.")
>          exit(0)

> Can we please split those CI changes into a separate PR, which can also easily be backported?

Ah sorry i need to rebase this PR. These changes shouldnt be part of it. They should be in master and backported already i think.
