From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 12:37:18 +0000
Message-ID: <419481.rc2163876769@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2163683187@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2163683187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163876769
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -131,17 +131,27 @@ jobs:
> [...]
> -                  return done()
> +                log('Last updated at', item.updated_at)
>                  stats.prs++
> -                log('URL', pull_request.html_url)
> +                log('URL', item.html_url)
> +
> +                const pull_number = item.number
> +                const issue_number = item.number

> at this stage we don't really know or care whether it is a PR or issue, right? So why not use `item.number` throughout?

This is not about what type the item is, but about what name the different endpoints expect. Some are "issue endpoints" and some are "pull request endpoints", even though they all operate for pull requests. So this just prepares two short variables to easily plug them into all requests. Having them next to each other makes it immediately clear that this is all about the same thing.

(that was my idea)

> In fact, I don't see `issue_number` _used_ in [64b9621](https://github.com/NixOS/nixpkgs/commit/64b96215ac0abf7b82f64ea4249194db47c059f6). Unless I'm missing something

It's used in a few places. They were all previously `issue_number: pull_request.number` and now are just `issue_number` (simplified field: value with the same name style).
