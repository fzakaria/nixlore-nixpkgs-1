From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 09:14:54 +0000
Message-ID: <419481.c2999497542@nixpkgs.nixlore.dev>
In-Reply-To: <419481@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#issuecomment-2999497542
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative, to counter that problem a bit, would be to create some kind of overlap. For example instead of creating batches of 100 and running a single one, we could make batches of 25 and then run 5 batches instead of 4 per run, with one of them overlapping. This should then catch those PRs that would have moved out of the current batch, because some PRs created earlier were merged in the meantime.

Edit: Or maybe not even in those smaller batches, but still 100. And then run the previous page, too, overlapping. This would have the effect that merge conflicts would be labeled in 12 hours instead of 24, because any PR will be looked at after 10 minutes again - when the merge commit has been computed. Might not be the worst thing to do.
