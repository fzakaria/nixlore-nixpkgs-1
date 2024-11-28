From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Thu, 28 Nov 2024 07:48:55 +0000
Message-ID: <359704.rc1861659475@nixpkgs.nixlore.dev>
In-Reply-To: <359704.patch.af1aa40e7332@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.patch.af1aa40e7332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1861659475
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

If master fails, we should as well. Users need to restart CI after master is fixed again.

```suggestion
            exit 1
```
