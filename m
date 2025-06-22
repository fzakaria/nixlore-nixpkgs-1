From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: log rate limits consistently
Date: Sun, 22 Jun 2025 21:10:13 +0000
Message-ID: <419080.rc2160493218@nixpkgs.nixlore.dev>
In-Reply-To: <419080.rc2160475506@nixpkgs.nixlore.dev>
References: <419080@nixpkgs.nixlore.dev> <419080.rc2160475506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419080#discussion_r2160493218
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -43,6 +43,11 @@ jobs:
>            ref: ${{ github.event.pull_request.head.sha }}
>            token: ${{ steps.app-token.outputs.token }}
>  
> +      - name: Log current API rate limits
> +        env:
> +          GH_TOKEN: ${{ steps.app-token.outputs.token }}
> +        run: gh api /rate_limit | jq

It seems when `gh` detects it shouldn't use a PAGER it reverts to compact output.

Tested this locally by piping into `cat`, which produces compact output. Running the command directly shows pretty output in my default PAGER (`less`).

Can't see any "output style" CLI flags documented, so piping to `jq` seems the best solution.
