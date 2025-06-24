From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 12:06:57 +0000
Message-ID: <419481.c3000082144@nixpkgs.nixlore.dev>
In-Reply-To: <419481@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#issuecomment-3000082144
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For stale issues/PRs, this could also be achieved with the inverse search to our "recently updated" search; i.e. a "not updated since" search. It could even be a search for "not updated since XYZ and also doesn't have stable label" to only get the relevant results.
> 
> This probably isn't necessary, because by their nature it isn't important to mark stale items as stale _immediately_, but just pointing out that it is technically possible.
> 
> Even so, would handling _adding_ the stable label separately simplify the main labeling step? I guess the main step would still need to _remove_ the stale label, so maybe not...

The problem is, that this simple search doesn't quite work: `updated` will also be changed *when we add the stale label*. That's why it's important to look at the timeline of events for the actually stale-relevant timestamp. We can't search for that. And this can very well be *older* than the `updated`, so we must look at all PRs, at least those not labeled stale already.

So essentially, we could only filter out those PRs that are already merge conflicted *and* stale. "only" is relative of course, because that's still a huge number. The problem is, we probably still need to run at least one go across all PRs, because the labels might be incorrectly set right now. Also, if we introduce new labels, we want them to appear on all PRs if possible, even those marked that way already.

Also consider the case of somebody adding the stale label manually - we'd suddenly skip looking at the PR, even though this PR might not actually be stale according to our rules at all.

So yeah, I think we really *need* to look at all PRs, even for stale.
