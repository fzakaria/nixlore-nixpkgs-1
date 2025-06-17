From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 13:15:37 +0000
Message-ID: <417512.rc2152249375@nixpkgs.nixlore.dev>
In-Reply-To: <417512.patch.4fe9129b7898@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev> <417512.patch.4fe9129b7898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#discussion_r2152249375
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

A little off topic, but reading [Use conditional requests if appropriate](https://docs.github.com/en/rest/using-the-rest-api/best-practices-for-using-the-rest-api?apiVersion=2022-11-28#use-conditional-requests-if-appropriate) makes me wonder if we can/should use something like an `if-modified-since` header, instead of getting all PRs and filtering client-side?

> For example, if a previous request returned a `last-modified` header value of `Wed, 25 Oct 2023 19:17:59 GMT`, you can use the `if-modified-since` header in a future request:
> 
> ```
> curl -H "Authorization: Bearer YOUR-TOKEN" https://api.github.com/repos/github/docs \
>     --include --header 'if-modified-since: Wed, 25 Oct 2023 19:17:59 GMT'
> ```
