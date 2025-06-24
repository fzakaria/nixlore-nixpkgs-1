From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 12:55:40 +0000
Message-ID: <419481.c3000375359@nixpkgs.nixlore.dev>
In-Reply-To: <419481@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#issuecomment-3000375359
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also gave it another test-run in my fork, still works, didn't break anything.

> Potentially for later: Issues should also be labeled as stale, so extend the logic to handle issues, too?

Certainly for later, because it will increase the number of items to look at massively. Especially initially this might be relevant, because:
- On the first few iterations, we are probably going to change labels on hundreds of PRs.
- Those will appear in the "updated" category *again* on the next run.

So until we are through the whole thing twice (because of merge-conflict labels, too), this will run a lot more PRs each run. This *should* still fit in easily with the resource limits, but if we take issues initially as well... then it might get a lot closer to the limit.

Edit: Also.. when we go through all PRs, I wonder how many more edge-cases we're going to hit that we didn't account for, yet :D
