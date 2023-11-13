From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-check-by-name: make all github-driven checks locally reproducible
Date: Mon, 13 Nov 2023 00:28:29 +0000
Message-ID: <266937.rc1390518440@nixpkgs.nixlore.dev>
In-Reply-To: <266937.patch.8187fe5bab80@nixpkgs.nixlore.dev>
References: <266937@nixpkgs.nixlore.dev> <266937.patch.8187fe5bab80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266937#discussion_r1390518440
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
> @@ -57,117 +32,47 @@ jobs:
> [...]
> -          echo "headSha=$(git rev-parse HEAD^2)" >> "$GITHUB_ENV"
> +          # Please don't put any logic here.  To ensure local
> +          # reproducibility, this file should only print diagnostics
> +          # (`env`, `set -x`) and execute scripts found elsewhere in
> +          # nixpkgs.
> +          env
> +          set -x
> +          exec pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/determine-pr-hashes.sh

This should also stay, it's GitHub-specific. Locally it's rarely the case to have a merge commit with the right parent commits.
