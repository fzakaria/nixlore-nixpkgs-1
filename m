From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 12:33:17 +0000
Message-ID: <419481.rc2163868718@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2163670947@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2163670947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163868718
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -131,17 +131,27 @@ jobs:
>              if (process.env.UPDATED_WITHIN && !/^\d+$/.test(process.env.UPDATED_WITHIN))
>                throw new Error('Please enter "updated within" as integer in hours.')
>  
> -            async function handlePullRequest(pull_request, done, cutoff) {
> +            async function handleIssueAndPullRequest(item) {

I went with just `handle(...)` to let the argument name do the talking: `handle(pull_request, ..)` at the first, `handle(item)` later.
