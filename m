From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: fix maintainer requests
Date: Fri, 03 Jan 2025 03:47:55 +0000
Message-ID: <370456.rc1901447159@nixpkgs.nixlore.dev>
In-Reply-To: <370456.patch.ab248be504bc@nixpkgs.nixlore.dev>
References: <370456@nixpkgs.nixlore.dev> <370456.patch.ab248be504bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370456#discussion_r1901447159
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -271,20 +286,21 @@ jobs:
> [...]
> +            | GH_TOKEN=${{ steps.app-token.outputs.token }} result/bin/process-reviewers.sh "$REPOSITORY" "$NUMBER" "$AUTHOR" \
>              > reviewers.json
>  
>            # Request reviewers from maintainers of changed output paths
>            GH_TOKEN=${{ steps.app-token.outputs.token }} gh api \
>              --method POST \
> -            /repos/${{ github.repository }}/pulls/${{ github.event.number }}/requested_reviewers \
> +            /repos/"$REPOSITORY"/pulls/"$NUMBER"/requested_reviewers \

I'm not very well-versed in GitHub Actions, but is there any real reason for this?
