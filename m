From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 11:14:09 +0000
Message-ID: <419481.rc2163683187@nixpkgs.nixlore.dev>
In-Reply-To: <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163683187
X-GitHub-Login: MattSturgeon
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

I don't understand why we need number bindings named for PRs and issues; at this stage we don't really know or care whether it is a PR or issue, right? So why not use `item.number` throughout?

In fact, I don't see `issue_number` _used_ in 64b96215ac0abf7b82f64ea4249194db47c059f6. Unless I'm missing something or it is used in a later commit?
