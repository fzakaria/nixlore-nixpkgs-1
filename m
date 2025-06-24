From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 11:53:17 +0000
Message-ID: <419481.r2953325480@nixpkgs.nixlore.dev>
In-Reply-To: <419481@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#pullrequestreview-2953325480
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 28458b3f8dfb58db9cebfa36f50601ae77c4a3eb's commit messages you mention we _need_ to iterate over all PRs for the stale and conflict labels:

> the much bigger one in being able to handle merge-conflict and stale labels properly later. For those, it's inevitable to eventually scan through all PRs.

This may be true for conflicts, because I'm not sure you can easily search for them. Even if you could, your comment here would apply:

> The attribute merge_commit_sha keeps the old value of null or the hash *until* the new test merge commit has either successfuly been created or failed so.

For stale issues/PRs, this could also be achieved with the inverse search to our "recently updated" search; i.e. a "not updated since" search. It could even be a search for "not updated since XYZ and also doesn't have stable label" to only get the relevant results.

This probably isn't necessary, because by their nature it isn't important to mark stale items as stale _immediately_, but just pointing out that it is technically possible.

Even so, would handling _adding_ the stable label separately simplify the main labeling step? I guess the main step would still need to _remove_ the stale label, so maybe not...

---

> I'd say we try it without overlap at first, see how many API requests this burns, see whether anybody notices any strange effect for more recent PRs - and only if this is actually relevant, introduce some overlap.

SGTM. Maybe add brief comments to the relevant parts of the code?
