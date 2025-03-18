From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Tue, 18 Mar 2025 21:59:04 +0000
Message-ID: <391087.rc2002089304@nixpkgs.nixlore.dev>
In-Reply-To: <391087.patch.60b30dd3164e@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev> <391087.patch.60b30dd3164e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#discussion_r2002089304
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/keep-sorted.yml b/.github/workflows/keep-sorted.yml
> @@ -0,0 +1,41 @@
> +name: Check that files are sorted
> +
> +on:
> +  pull_request_target:
> +    types: [opened, synchronize, reopened, edited]

Do we really need to run this on `edited`, aka "base branch changed"?

If it was passing before and does not introduce merge conflicts, the context of the diff should make sure that it will also pass after changing the base branch.
