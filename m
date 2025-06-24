From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 14:44:55 +0000
Message-ID: <419481.rc2164228802@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2164165497@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2164165497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2164228802
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -232,81 +193,187 @@ jobs:
> [...]
> +                    // of this function.
> +                    // The attribute merge_commit_sha keeps the old value of null or the hash *until*
> +                    // the new test merge commit has either successfully been created or failed so.
> +                    // This essentially means we are updating the merge conflict label in two steps:
> +                    // On the first pass of the day, we just fetch the pull request, which triggers
> +                    // the creation. At this stage, the label is likely not updated, yet.
> +                    // The second pass will then read the result from the first pass and set the label.
> +                    '2.status: merge conflict': !pull_request.merge_commit_sha,

> Instead, what we could do: Only set the merge-conflict label if a certain amount of time has passed since the creation. So, for example, within the first 10 minutes after a PR is created, don't trust `merge_commit_sha = null`.

This is really ugly, but it should work :sweat_smile:
