From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ci/check-cherry-picks: fail without proper cherry-pick
Date: Wed, 28 May 2025 15:27:50 +0000
Message-ID: <411709.c2916763360@nixpkgs.nixlore.dev>
In-Reply-To: <411709@nixpkgs.nixlore.dev>
References: <411709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411709#issuecomment-2916763360
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's pretty low value. What I'm trying to get at is something that others can see that indicates the difference between inattention to detail (the CI failed but was ignored) and intentionality (the CI failed, and I'm telling everyone there's a reason that's OK.)

I see. I think you mean to post the comment whenever the cherry-pick job fails, while I'd only post a comment if it fails for the reason "couldn't find a commit hash in commit message" (aka, did you cherry-pick with `-x`?). The most frequent (and legitimate) failure of this job is when the commit was properly cherry-picked, but differs in content (aka merge conflicts had to be resolved). The question is whether we'd want to post a comment in that case, too?

Since the current error message says "Note this should not necessarily be treated as a hard fail, but a reviewer's attention should be drawn to it and github actions have no way of doing that but to raise a 'failure'"... maybe we actually want a comment **instead** of a failure?

So if we don't fail the check anymore, but instead show a single comment (which would be updated on subsequent runs) with all the details of the check... that would make it much easier to check those differences are valid. We wouldn't have to go through the job logs anymore...

And yes, in this case I can see the checkbox being helpful as a sign of "yeah, I checked this".
