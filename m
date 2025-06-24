From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 12:42:42 +0000
Message-ID: <419481.rc2163888777@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2163688080@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2163688080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163888777
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -131,17 +131,27 @@ jobs:
> [...]
> +                log('URL', item.html_url)
> +
> +                const pull_number = item.number
> +                const issue_number = item.number
> +
> +                // The search result is of a format that works for both issues and pull requests and thus
> +                // does not have all fields of a full pull_request response. When triggered via pull_request
> +                // event, we already have a full pull request object, though.

It now reads like this:

```
                // The search result is of a format that works for both issues and pull requests and thus
                // does not have all fields of a full pull_request response. Notably, it is missing `head.sha`,
                // which we need to fetch the workflow run below. When triggered via pull_request event,
                // this field is already available.
```

This works well with the addition of the merge commit later on.
