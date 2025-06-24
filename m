From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 11:17:04 +0000
Message-ID: <419481.rc2163688080@nixpkgs.nixlore.dev>
In-Reply-To: <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163688080
X-GitHub-Login: MattSturgeon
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

```suggestion
                // event, we already have a full pull request object, though.
                // Test this by checking for 'head', which is only present on PR objects.
```

EDIT: I made this suggestion on the earlier commit adding the _above_ comment, however my suggested wording is awkward alongside the _below_ comment added by 8d857cb55a881c8028e027738cf7b44a6301e7b1
