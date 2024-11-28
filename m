From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Thu, 28 Nov 2024 07:46:30 +0000
Message-ID: <359704.rc1861656766@nixpkgs.nixlore.dev>
In-Reply-To: <359704.patch.af1aa40e7332@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.patch.af1aa40e7332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1861656766
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -124,18 +150,71 @@ jobs:
> [...]
> +        run: |
> +          set -e
> +
> +          # TODO: Wait until it's done
> +          # Get the latest eval.yml workflow run for the PR's base commit
> +          if ! run=$(gh api --method GET /repos/"$REPOSITORY"/actions/workflows/eval.yml/runs \
> +            -f head_sha="$BASE_SHA" \
> +            --jq '.workflow_runs | sort_by(.run_started_at) | .[-1]')

```suggestion
            --jq '.workflow_runs | sort_by(.run_started_at) | .[-1]') \
```
