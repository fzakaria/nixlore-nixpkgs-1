From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "workflows/labels: manage stale & merge conflict labels"
Date: Tue, 24 Jun 2025 19:41:39 +0000
Message-ID: <419654.rc2164763491@nixpkgs.nixlore.dev>
In-Reply-To: <419654.patch.579bfd48daf8@nixpkgs.nixlore.dev>
References: <419654@nixpkgs.nixlore.dev> <419654.patch.579bfd48daf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419654#discussion_r2164763491
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -232,82 +193,223 @@ jobs:
> [...]
> +                    // of this function.
> +                    // The attribute merge_commit_sha keeps the old value of null or the hash *until*
> +                    // the new test merge commit has either successfully been created or failed so.
> +                    // This essentially means we are updating the merge conflict label in two steps:
> +                    // On the first pass of the day, we just fetch the pull request, which triggers
> +                    // the creation. At this stage, the label is likely not updated, yet.
> +                    // The second pass will then read the result from the first pass and set the label.
> +                    '2.status: merge conflict': !pull_request.merge_commit_sha && conflict_not_before < new Date(),

This usage makes me question the `conflict_not_before` name.

Perhaps the logic would be more understandable if we had a `conflict_cutoff` date, representing `now - 3m`, then we compare `new Date(pull_request.created_at) < conflict_cutoff` ?
