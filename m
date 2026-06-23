From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-regressions: disable failing test for i686
Date: Tue, 23 Jun 2026 19:14:45 +0000
Message-ID: <388204.c4782617575@nixpkgs.nixlore.dev>
In-Reply-To: <388204@nixpkgs.nixlore.dev>
References: <388204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388204#issuecomment-4782617575
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this pull request had been sitting around for a while, [someone else submitted another pull request that also fixes #387297](https://github.com/NixOS/nixpkgs/pull/450358). [That pull request has already been merged.](https://github.com/NixOS/nixpkgs/pull/450358#event-20580141134) As a result, I can no longer reproduce #387297 using 610f6787ce24454ddeb9407940f53892a7aa9aed (a commit that was recently the tip of the `master` branch).

Since #387297 has already been fixed, I no longer think that it makes sense to merge this pull request. It kind of sucks that that other pull request was merged instead of this one (after all, this pull request was here first, and it’s not like there were any outstanding review comments on this pull request), but I guess that that’s just the way that the cookie crumbles sometimes.

Interestingly enough, the description for that other pull request says:

> Closes #387297
> Closes #388204

Based on those lines in the description, you would think that both the original issue (#387297) and this pull request (#388204) would have automatically been closed, but they weren’t automatically closed when that other pull request got merged. This appears to be a quirk of how GitHub works. [At the moment, GitHub’s documentation about using keywords to link issues to pull requests says:](https://github.com/github/docs/blob/03189d841e653161ad30f031444f491ca01bd680/content/issues/tracking-your-work-with-issues/using-issues/linking-a-pull-request-to-an-issue.md#about-linked-issues-and-pull-requests)

> The special keywords in a pull request description are interpreted only when the pull request targets the repository's _default_ branch. If the pull request targets _any other branch_, then these keywords are ignored, no links are created, and merging the PR has no effect on the issues.

I guess that #387297 and #388204 weren’t closed automatically because the target branch for that other pull request was the `staging` branch (which isn’t Nixpkgs’s default branch). 

With that GitHub quirk in mind, I’m manually closing #387297 and #388204.
