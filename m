From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/hydra-report.hs: migrate to nix-eval-jobs
Date: Thu, 07 Aug 2025 20:07:29 +0000
Message-ID: <425216.rc2261299092@nixpkgs.nixlore.dev>
In-Reply-To: <425216.rc2257561998@nixpkgs.nixlore.dev>
References: <425216@nixpkgs.nixlore.dev> <425216.rc2257561998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425216#discussion_r2261299092
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
> @@ -218,59 +221,50 @@ hydraJSONQuery = hydraQuery jsonResponse
> [...]
> +nixEvalParams =
> +  [
> +    -- options necessary to make nix-eval-jobs behave like hydra-eval-jobs used to
> +    -- https://github.com/NixOS/hydra/commit/d84ff32ce600204c6473889a3ff16cd6053533c9
> +    "--meta",
> +    "--constituents",
> +    "--force-recurse",
> +    "--max-jobs", "1",

I copied this from https://github.com/NixOS/hydra/pull/1421/commits/d84ff32ce600204c6473889a3ff16cd6053533c9#diff-0ef35af5b6081d2ce209a331fd8aab0f635d4270a4b427eb807e8c701c7acadbR380. I don't think `hydra-eval-jobs` used to be parallel. I could imagine the default memory limit is an issue, but I'm not sure. I assume the problem with parallelism is that a lot of redundant work is done since the Nix evaluator itself is not parallel.
