From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Marvin v3: Tracking a PR's lifecycle
Date: Wed, 25 Jun 2025 18:41:10 +0000
Message-ID: <371069.c3005782872@nixpkgs.nixlore.dev>
In-Reply-To: <371069@nixpkgs.nixlore.dev>
References: <371069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371069#issuecomment-3005782872
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it some more, there is a gap between these two:

> `4.stage: awaiting review`, for when a PR has review requests, but no published reviews yet.
> `4.stage: awaiting changes`, for when there is any published review with unresolved comments.

So, I got a review, the state changes to "awaiting changes". I address those... what will the state now become? I'm not going to approve it as the author, I need a reviewer to come in (again). So the state should arguably be "awaiting review" again (?).

Aka: *Every* PR *must* be, per definition, in one of the 3 states "awaiting reviewer", "awaiting review" or "awaiting changes". "awaiting reviewer" is pretty clear, but the other two must be defined in a `awaiting review == ! awaiting changes` relationship.

Thus, I would argue, that one of the two labels is not required. I would drop "awaiting changes". So, a PR either has an "awaiting review" label - or it doesn't.

"awaiting review" should be defined as:
- there are reviewers requested
- all given review comments have been resolved

So it would be set initially, when no reviews have been given, but it would also be set once the changes have been made.

> Should any comment by a pinged reviewer count as a review? We could make a 👍 reaction by the "reviewer" or PR author count as it being resolved.

I feat this would make it incredibly error-prone. If somebody comments without giving a review, the worst thing that happens is.. that the PR *keeps* the "awaiting review" label. Which is not bad, it only invites more reviews.

> I fear also that nit reviews will with this automation make otherwise correct PRs far less discoverable.

*If* we do https://github.com/NixOS/org/issues/122#issuecomment-2962111269, we might make a distinction between "requested changes" and... everything else. Everything that is not "requested changes" is automatically a nit.

I can't find a reasonable way *how* to take this into account, though :/
