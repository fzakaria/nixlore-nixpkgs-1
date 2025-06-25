From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "workflows/labels: manage stale & merge conflict labels"
Date: Wed, 25 Jun 2025 07:57:01 +0000
Message-ID: <419654.rc2166057182@nixpkgs.nixlore.dev>
In-Reply-To: <419654.patch.579bfd48daf8@nixpkgs.nixlore.dev>
References: <419654@nixpkgs.nixlore.dev> <419654.patch.579bfd48daf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419654#discussion_r2166057182
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -271,7 +278,7 @@ jobs:
>                      // On the first pass of the day, we just fetch the pull request, which triggers
>                      // the creation. At this stage, the label is likely not updated, yet.
>                      // The second pass will then read the result from the first pass and set the label.
> -                    '2.status: merge conflict': !pull_request.merge_commit_sha,
> +                    '2.status: merge conflict': merge_commit_sha_valid && !pull_request.merge_commit_sha,

This doesn't work, yet, because `pull_request` is not updated in pull request events. It's the context taken from the *start* of the workflow, which is right after the PR was opened. We might need to do that additional API request.

(on a run now, can only look into this in ~2 hours - some pull requests will be initially marked as "merge conflict" right now, which is not the end of the world)
