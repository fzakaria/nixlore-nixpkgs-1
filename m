From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 13:44:43 +0000
Message-ID: <417512.rc2152321189@nixpkgs.nixlore.dev>
In-Reply-To: <417512.rc2152232837@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev> <417512.rc2152232837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#discussion_r2152321189
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -200,6 +238,9 @@ jobs:
>                .map(({ reason }) => core.setFailed(`${reason.message}\n${reason.cause.stack}`))
>              )
>  
> +            // API requests are approximate, because the artifactClient makes some as well.
> +            core.notice(`Processed ${stats.prs} PRs and made up to ${stats.requests + stats.prs * 3} API requests.`)

Took me a bit to get the stats correct, needed to restructure the Promise stuff a bit to really await all of them before printing the stats.

Putting the `/rate_limit` logs next to it, it shows that the artifact client makes *one* additional API request per artifact + the download. The latter doesn't count against the limit, though.

TLDR: The stats are now accurate, so removed the approximation here.
