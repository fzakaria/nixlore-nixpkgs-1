From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "workflows/labels: manage stale & merge conflict labels"
Date: Wed, 25 Jun 2025 07:41:07 +0000
Message-ID: <419654.rc2166026721@nixpkgs.nixlore.dev>
In-Reply-To: <419654.patch.579bfd48daf8@nixpkgs.nixlore.dev>
References: <419654@nixpkgs.nixlore.dev> <419654.patch.579bfd48daf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419654#discussion_r2166026721
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -226,11 +226,32 @@ jobs:
> [...]
> +                    'review_dismissed',
> +                    'review_requested',
> +                    'reviewed', // uses submitted_at
> +                    'unlocked',
> +                    'unmarked_as_duplicate',
> +                  ].includes(event))
> +                  .map(({ created_at, updated_at, committer, submitted_at }) => new Date(updated_at ?? created_at ?? submitted_at ?? committer.date))
> +                  .sort()

Seems like `.sort()` on Date objects doesn't properly work. I get this as an intermediate step:

```
[
  2024-02-20T23:00:15.000Z,
  2024-02-20T22:11:22.000Z,
  2024-02-20T20:15:51.000Z,
  2024-02-20T01:08:52.000Z,
  2024-02-20T01:08:52.000Z,
  2024-02-20T01:08:51.000Z,
  2024-02-20T01:08:51.000Z,
  2024-02-20T00:24:55.000Z,
  2024-02-22T00:32:19.000Z,
  2025-03-30T11:35:39.000Z,
  2025-03-30T11:27:01.000Z,
  2025-03-30T09:33:32.000Z,
  2024-03-23T17:08:45.000Z
]
```

Random quote from the internet:

> This happens because the sort() method works by sorting the string representations of elements, not the actual elements.

gnah...
