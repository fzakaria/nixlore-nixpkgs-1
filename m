From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/hydra-report.hs: migrate to nix-eval-jobs
Date: Wed, 06 Aug 2025 15:32:42 +0000
Message-ID: <425216.rc2257573403@nixpkgs.nixlore.dev>
In-Reply-To: <425216.patch.10a411f8293b@nixpkgs.nixlore.dev>
References: <425216@nixpkgs.nixlore.dev> <425216.patch.10a411f8293b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425216#discussion_r2257573403
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/hydra-report.hs b/maintainers/scripts/haskell/hydra-report.hs
> @@ -218,59 +221,50 @@ hydraJSONQuery = hydraQuery jsonResponse
> [...]
> -hydraEvalCommand = "hydra-eval-jobs"
> +nixEvalJobsCommand :: FilePath
> +nixEvalJobsCommand = "nix-eval-jobs"
>  
> -hydraEvalParams :: [String]
> -hydraEvalParams = ["-I", ".", "pkgs/top-level/release-haskell.nix"]
> +nixEvalParams :: [String]
> +nixEvalParams =

For consistency:

```suggestion
nixEvalJobsParams :: [String]
nixEvalJobsParams =
```
