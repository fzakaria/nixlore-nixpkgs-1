From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Thu, 28 Nov 2024 07:34:11 +0000
Message-ID: <359704.rc1861643025@nixpkgs.nixlore.dev>
In-Reply-To: <359704.patch.af1aa40e7332@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.patch.af1aa40e7332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1861643025
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -124,18 +150,71 @@ jobs:
> [...]
> +        if: needs.attrs.outputs.baseSha
> +        id: baseRunId
> +        run: |
> +          set -e
> +
> +          # TODO: Wait until it's done
> +          # Get the latest eval.yml workflow run for the PR's base commit
> +          if ! run=$(gh api --method GET /repos/"$REPOSITORY"/actions/workflows/eval.yml/runs \

I also thought about this waiting a bit. When our github workers are no congested, I think waiting is fine because master and PRs are started at the same time. However we should add a timeout here i.e. 10 minutes to make sure we are not deadlocking in the case that all eval workers are waiting for some master branches to finish.
