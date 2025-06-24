From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 11:11:09 +0000
Message-ID: <419481.rc2163677256@nixpkgs.nixlore.dev>
In-Reply-To: <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163677256
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -131,17 +131,27 @@ jobs:
> [...]
>                throw new Error('Please enter "updated within" as integer in hours.')
>  
> -            async function handlePullRequest(pull_request, done, cutoff) {
> +            async function handleIssueAndPullRequest(item) {
>                try {
>                  const log = (k,v,skip) => {
> -                  core.info(`PR #${pull_request.number} - ${k}: ${v}` + (skip ? ' (skipped)' : ''))
> +                  core.info(`#${item.number} - ${k}: ${v}` + (skip ? ' (skipped)' : ''))

We could take a leaf out of kotlin's book and rename `item` -> `it`?
