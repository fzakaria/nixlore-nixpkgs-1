From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 12:19:41 +0000
Message-ID: <417512.rc2152121634@nixpkgs.nixlore.dev>
In-Reply-To: <417512.rc2152093733@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev> <417512.rc2152093733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#discussion_r2152121634
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -39,20 +39,43 @@ jobs:
> [...]
> +              // Avoid concurrent requests
> +              maxConcurrent: 1,
> +              reservoir: 2500, // Half of the actual limit, because other jobs need some, too!
> +              reservoirRefreshAmount: 2500,
> +              reservoirRefreshInterval: 60 * 60 * 1000
> +            })
> +            // Pause between mutative requests
> +            const writeLimits = new Bottleneck({ minTime: 1000 }).chain(allLimits)

Hopefully it works, too. I still haven't run it once :D
