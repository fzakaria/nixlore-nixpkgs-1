From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Thu, 29 May 2025 13:17:36 +0000
Message-ID: <412068.rc2113925451@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2113881599@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2113881599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2113925451
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cherry-picks.yml b/.github/workflows/check-cherry-picks.yml
> @@ -24,8 +25,91 @@ jobs:
> [...]
>            HEAD_SHA: ${{ github.event.pull_request.head.sha }}
>          run: |
> -          ./trusted/ci/check-cherry-picks.sh "$BASE_SHA" "$HEAD_SHA"
> +          ./trusted/ci/check-cherry-picks.sh "$BASE_SHA" "$HEAD_SHA" checked-cherry-picks.md
> +          if [ -s checked-cherry-picks.md ]; then
> +            {
> +              cat trusted/ci/check-cherry-picks.md checked-cherry-picks.md
> +              echo -e "\n_Hint: The diffs are also available in the runner logs with slightly better highlighting._"

See other comment... I had the link on exactly those two words before, too :D
