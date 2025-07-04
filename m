From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: increase limit of PR reviewers and assign first few if too many
Date: Fri, 04 Jul 2025 12:25:44 +0000
Message-ID: <422380.r2987004581@nixpkgs.nixlore.dev>
In-Reply-To: <422380@nixpkgs.nixlore.dev>
References: <422380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422380#pullrequestreview-2987004581
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

While I agree with the motivation behind this PR, I share @wolfgangwalther's concerns with the implementation.

In particular:[^1]

> One problem: To make this work reliably, the reviewers _need_ to be sorted before taking the first X reviewers. Otherwise you might get a _different_ 10 reviewers each time the PR is pushed to - effectively leading to many more reviewers requested again.
> 
> Once we need to think about order... we need to be smarter than just saying "let's sort alphabetically". Because that would mean that some people are always requested and others are never.

This means the current impl could potentially request different people each time it runs, or if there was some intrinsic order it'd be biased towards reviewers based on that order, meaning some users will arbitrarily get more review requests than others.

My instinct is that we could come up with a deterministically random order, perhaps by hashing the PR number combined with the user?[^2] That way each PR essentially gets its own sorting algorithm.


[^1]: While I've focused on this specific concern, we'd also need to think about the other concerns and context raised when coming up with a solution.
[^2]: E.g. `user.sort_key = hash(pr_number + user.id)`; this feels like it'd shuffle fairly well
