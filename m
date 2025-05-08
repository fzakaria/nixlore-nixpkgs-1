From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Thu, 08 May 2025 07:42:47 +0000
Message-ID: <394797.c2862089357@nixpkgs.nixlore.dev>
In-Reply-To: <394797@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2862089357
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it may be a matter of adding a trailing / or a `/**`.

No, that's unrelated. The codeowners file works as expected.

The reason is, because changes to this PR were added incrementally. In the beginning, not so many files were touched, yet, so the codeowners ping worked. After a while, there were too many codeowners to ping, thus the last run of CodeOwners / Request has this output:

```
Too many reviewers (hsjobeki ericson2314 philiptaron emilazy getpsyched risicle lesuisse reckenrode fricklerhandwerk mweinelt wolfgangwalther artturin infinisil), skipping review requests
```

The limit is set to **10** btw. - this limit is not a hard limit by GitHub, but one imposed by us. The idea is that once you touch as many files, it doesn't make sense to ping a ton of code owners, but the authors should explicitly select their reviewers instead.

It's unfortunate that the "request code owner reviews" job is still showing "green / succeed" in the checklist in this case. We had it failing before, but it was changed to succeed in #375354. Neither is perfect. Ideally, we'd have a "skipped" appearance, but that's not easily possible - I tried, but failed, so far.

> If it were up to me these changes would be reverted in full pending further work and sufficient discussion and review.

> Supportive of reverting this before branch-off.

What's the state here, will this be kept or reverted?
