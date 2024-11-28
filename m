From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Thu, 28 Nov 2024 07:48:16 +0000
Message-ID: <359704.rc1861658642@nixpkgs.nixlore.dev>
In-Reply-To: <359704.rc1861643025@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.rc1861643025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1861658642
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

Ah. But since you check if there is any run for master available, we should have the deadlock case covered.
