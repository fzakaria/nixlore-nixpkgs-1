From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 08:02:37 +0000
Message-ID: <419481.c2999248539@nixpkgs.nixlore.dev>
In-Reply-To: <419481@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#issuecomment-2999248539
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some PRs might be hit twice in the same run, when they are both on the current page and recently updated.

One approach would be to remember which PR numbers this run has looked at in a Set, Array, or Object; i.e. when either the "recent" or "backlog" code path starts work on a PR, it does its work within a java-style `visitedPullRequests.computeIfAbsent()`, or simply after an `includes()` check.

If checking for presence in the set and _adding_ to the set aren't done in one atomic transaction, there's still potential for a race condition... But I guess that's pretty unlikely, and not too important; the worst that'd happen is a PR is checked twice.
