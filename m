From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 13:24:20 +0000
Message-ID: <417512.rc2152271709@nixpkgs.nixlore.dev>
In-Reply-To: <417512.rc2152249375@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev> <417512.rc2152249375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#discussion_r2152271709
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -101,10 +134,14 @@ jobs:
> [...]
> +                  const log = (k,v,skip) => {
> +                    core.info(`PR #${pull_request.number} - ${k}: ${v}` + skip ? ' (skipped)' : '')
> +                    return skip
> +                  }
> 
> -                  log('Last updated at', pull_request.updated_at)
> -                  if (new Date(pull_request.updated_at) < cutoff) return done()
> +                  if (log('Last updated at', pull_request.updated_at, new Date(pull_request.updated_at) < cutoff))

If this is appropriate, it doesn't have to be done as part of this PR. There's value in keeping each individual focused and minimal where possible :grin:
