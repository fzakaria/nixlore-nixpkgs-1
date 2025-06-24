From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 11:08:46 +0000
Message-ID: <419481.rc2163670947@nixpkgs.nixlore.dev>
In-Reply-To: <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163670947
X-GitHub-Login: MattSturgeon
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

I understand you've named this function to reflect the API name "search issues and pull requests".

However, I think the name here is odd since each element returned by the API is not an issue **and** PR, but an issue **or** PR.

We could sidestep this with a more generic name like `handleItem`, `handleEntry`, or `handleElement`, but that is less descriptive...

Would `handleIssueOrPullRequest` work?
