From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 16:29:16 +0000
Message-ID: <417512.c2981033239@nixpkgs.nixlore.dev>
In-Reply-To: <417512@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#issuecomment-2981033239
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we extrapolate out to an hour, `650*4` is 2600, so roughly half our ratelimit.

We peaked at 3,5k within the last hours: https://github.com/NixOS/nixpkgs/actions/runs/15711865736/job/44271778267

If we take another 1k from the labels job.. that's still way to close to the limit. So...

> If the numbers are reasonable, we could calibrate the reservoir such that a typical run would not be affected by our internal bottleneck, while still being maximally restrictive to avoid atypical runs impacting on our overall limits.

I guess we should lower our hourly reservoir for labels to something like.. 250, maybe?

> So to test this PR, we need a larger run of multiple hours to "stress test" our bottlenecking.

Yes, although we should maybe only do this:
- with a lower limit of 250
- when we're close to the reset point, so that if rate limits go off, we just have a cool down of a few minutes and not half an hour or more
