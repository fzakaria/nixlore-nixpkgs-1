From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "workflows/labels: manage stale & merge conflict labels"
Date: Tue, 24 Jun 2025 19:55:26 +0000
Message-ID: <419654.rc2164784530@nixpkgs.nixlore.dev>
In-Reply-To: <419654.rc2164753900@nixpkgs.nixlore.dev>
References: <419654@nixpkgs.nixlore.dev> <419654.rc2164753900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419654#discussion_r2164784530
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -232,81 +193,187 @@ jobs:
> [...]
> +                page: total_runs % Math.ceil(total_pulls / 100)
> +              })).data.items
> +
> +              // Some items might be in both search results, so filtering out duplicates as well.
> +              const items = [].concat(updatedItems, allItems)
> +                .filter((thisItem, idx, arr) => idx == arr.findIndex(firstItem => firstItem.number == thisItem.number))
> +
> +              ;(await Promise.allSettled(items.map(handle)))

Yes. This is one of the very few cases where a `;` is needed in Javascript - because this command starts with `(`. Without `;`, this would be interpreted as a function call on the result of the line before... which results in very funny / odd error messages. I previously had the `;` at the end of the line before.. but then it bit me more than once after moving things around, so I moved it where it belongs: To that odd parenthesized top-level await statement.
