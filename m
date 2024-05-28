From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [Backport release-23.11] tailscale: 1.58.2 -> 1.66.4
Date: Tue, 28 May 2024 10:57:20 +0000
Message-ID: <313691.c2134929408@nixpkgs.nixlore.dev>
In-Reply-To: <313691@nixpkgs.nixlore.dev>
References: <313691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313691#issuecomment-2134929408
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm failing to find the comment on an old update PR but tailscale have a commitment to backwards compatibility and said it should be fine to backport everything unless specified.

I do tend to put backport labels on the PR but the dependency on go 1.22 is a bit of a pain.
I've not seen a standalone patch for this issue. I strongly suspect that with a large update history the patch wouldn't cleanly apply.
It might be possible to modify tailscale to build on 1.21 depending on the features they're using. If 23.11 was going to be alive longer and we couldn't backport 1.22 then I'd potentially consider that.

But with just backporting a security patch to an old release it becomes tricky because you need to fully understand the fix, port that to the older release. It is possible that alone might not be a sufficient fix for the older release, so there's extra validation that you'd ideally want to do. And then there's the matter of identifying that release as fixed which I don't think would happen on the tailscale.com dashboard.

So yeah in this case I think the policy of backporting all updates fits best.

---

Seems like aarch64-darwin go build is busted "no space left on device" could be intermittent?
