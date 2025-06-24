From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 12:38:57 +0000
Message-ID: <419481.rc2163880181@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2163691503@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2163691503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163880181
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -131,17 +131,27 @@ jobs:
> [...]
> +
> +                // The search result is of a format that works for both issues and pull requests and thus
> +                // does not have all fields of a full pull_request response. When triggered via pull_request
> +                // event, we already have a full pull request object, though.
> +                const pull_request = item.head ? item : (await github.rest.pulls.get({
> +                  ...context.repo,
> +                  pull_number
> +                })).data

Correct, this is the first part where it's a PR. I wouldn't do anything about throwing an error here, because I already have a follow-up branch working on supporting issues. So this would be removed immediately again. But yes, that branch has a `if (pull request)` right before this snippet :)
