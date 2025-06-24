From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 12:44:29 +0000
Message-ID: <419481.rc2163894516@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2163748178@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2163748178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163894516
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -234,6 +236,18 @@ jobs:
> [...]
> +                    // of this function.
> +                    // The attribute merge_commit_sha keeps the old value of null or the hash *until*
> +                    // the new test merge commit has either successfuly been created or failed so.
> +                    // This essentially means we are updating the merge conflict label in two steps:
> +                    // On the first pass of the day, we just fetch the pull request, which triggers
> +                    // the creation. At this stage, the label is likely not updated, yet.
> +                    // The second pass will then read the result from the first pass and set the label.
> +                    '2.status: merge conflict': !Boolean(pull_request.merge_commit_sha),

A: Because I had the logic wrong the first time around! I only had `Boolean(pull_request.merge_commit_sha)`, which turned out to be wrong, so I added `!`. Removed the `Boolean(...)` now. :)
