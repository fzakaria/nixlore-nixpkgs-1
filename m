From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Thu, 28 Nov 2024 07:50:11 +0000
Message-ID: <359704.rc1861660879@nixpkgs.nixlore.dev>
In-Reply-To: <359704.rc1861659475@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.rc1861659475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1861660879
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -124,18 +150,71 @@ jobs:
> [...]
> +            echo "Workflow not done, waiting 10 seconds before checking again"
> +            sleep 10
> +            conclusion=$(gh api /repos/"$REPOSITORY"/actions/runs/"$runId" --jq '.conclusion')
> +          done
> +
> +          if [[ "$conclusion" != "success" ]]; then
> +            echo "Workflow was not successful, cannot make comparison"
> +            exit 0

Mhm. But maybe we don't need to fail actually. If we test based on master, we likely see the same errors anyway.
