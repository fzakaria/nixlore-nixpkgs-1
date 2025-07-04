From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: increase limit of PR reviewers and assign first few if too many
Date: Fri, 04 Jul 2025 11:02:20 +0000
Message-ID: <422380.c3035617259@nixpkgs.nixlore.dev>
In-Reply-To: <422380@nixpkgs.nixlore.dev>
References: <422380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422380#issuecomment-3035617259
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

15 is too much for my taste. That's because this limit *applies twice*. Once for codeowners and once for maintainers. Thus, you might end up with 30 reviewers overall this way, in the extreme case.

The same approach of only assigning *some* of the reviewers would also work with 10, though.

One problem: To make this work reliably, the reviewers *need* to be sorted before taking the first X reviewers. Otherwise you might get a *different* 10 reviewers each time the PR is pushed to - effectively leading to many more reviewers requested again.

Once we need to think about order... we need to be smarter than just saying "let's sort alphabetically". Because that would mean that some people are always requested and others are never.

TLDR: I understand and share the concern, but I think the solution is not that easy.

---

The bigger picture of what I have in mind regarding requesting reviewers (also see #371069) is roughly along these lines:
- In #422069 we'll add a label "needs: reviewers" for PRs without reviewers.
- We should change the limit of requested reviewers to "actually pending review requests" (aka by checking how many are *already* requested) and not at the time of "creating the list of potential reviewers". When I create a PR and request 5 reviewers already, I don't want another 10 codeowners and 10 maintainers pinged. I want - max - another 5 people pinged. 10 should be the overall limit.
- If we have more than 10 potential reviewers, we should try to find a way to request the *best* reviewers. Some reviewers might be responsible for *multiple* of the packages that are touched, prefer them. Some reviewers might be committers, prefer them (?). Other rules can probably also be made up.
- In general, I think review requests should *expire*, when the reviewer is not responding in a certain amount of time.
- When a review request expires, other reviewers, who might have been skipped earlier, can be requested. We're rotating through, until somebody cares.

This is not easily done here, but we should work towards that goal, imho.
