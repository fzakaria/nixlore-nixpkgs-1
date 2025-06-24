From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 08:22:16 +0000
Message-ID: <419481.c2999310916@nixpkgs.nixlore.dev>
In-Reply-To: <419481@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#issuecomment-2999310916
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One approach would be to remember which PR numbers this run has looked at in a Set, Array, or Object

This would work, but it could also be done without race condition: With the new approach, we don't need to iterate over the response in steps and eventually call `done()` - the search will return only those PRs that we want to look at anyway. Thus, I am fetching the whole search response at once before. At this stage, we could also filter out duplicates, before we even start looking at them.

I also considered an alternative: The list-of-updated PRs contains this search query `updated:>=${cutoff.toISOString()}`. It should be enough to add the reverse of that condition to the `allOptions` query, so that the big list doesn't even contain the duplicates to start with. But this would cause the big list to change more frequently from run-to-run and thus make it more likely to miss some PRs when going from page-to-page in different runs. This problem still exists when older PRs are merged or closed, the whole list will shift a bit and thus some PRs will be lost in the current iteration. But merging/closing happens on a much smaller scale than "every update", so I wouldn't want to do it the filter way.

---

Edit: I think something like this should do it:

```diff
               const items = [].concat(updatedItems, allItems)
+                .filter((thisItem, idx, arr) => idx == arr.findIndex(firstItem => firstItem.number == thisItem.number))
```
