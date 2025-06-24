From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 11:18:56 +0000
Message-ID: <419481.rc2163691503@nixpkgs.nixlore.dev>
In-Reply-To: <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163691503
X-GitHub-Login: MattSturgeon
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

This is the first place where we assume the item is a PR, right?

Should we handle the case where it is not (maybe throw an error)?

I assume doing that _isn't_ needed; IIUC this case would only happen if we refactored the workflow to also label issues but forgot to update this part of the implementation.
