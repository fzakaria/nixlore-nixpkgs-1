From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-check-by-name: make all github-driven checks locally reproducible
Date: Mon, 13 Nov 2023 00:06:13 +0000
Message-ID: <266937.rc1390513736@nixpkgs.nixlore.dev>
In-Reply-To: <266937.patch.8187fe5bab80@nixpkgs.nixlore.dev>
References: <266937@nixpkgs.nixlore.dev> <266937.patch.8187fe5bab80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266937#discussion_r1390513736
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
> @@ -21,34 +21,9 @@ jobs:
> [...]
> -          else
> -            echo "The PR cannot be merged, it has a merge conflict"
> -            exit 1
> -          fi
> -          echo "mergedSha=$mergedSha" >> "$GITHUB_ENV"
> +          env
> +          set -x
> +          exec pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/check-mergeability.sh

This is very GitHub Actions specific. Locally you'd want to test your current working tree, not the PR's HEAD, so this should stay here.
