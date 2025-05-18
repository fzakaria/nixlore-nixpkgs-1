From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval stats comparisons are sometimes incorrect
Date: Sun, 18 May 2025 21:00:42 +0000
Message-ID: <407474.c2889209417@nixpkgs.nixlore.dev>
In-Reply-To: <407474@nixpkgs.nixlore.dev>
References: <407474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407474#issuecomment-2889209417
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will look into it. This might not be a bug necessarily due to how the CI works now.

*mean_%_change* is not an *overall % change* because we compare chunks, and then calculate the average. CPU time is especially noisy. 

In the test we compare very noisy chunks pair-wise (t-test, https://en.wikipedia.org/wiki/Student%27s_t-test) 


> The CPU time went up slightly, but the difference is so small and inconsistent across runs that it’s not likely a real effect.

Thought i admit it is very confusing, that the results have different signs and i will try to investigate further if there is a real issue. 

At the least we need to properly document how to read the stats.

For example the p_value:
p = 0.6568
There’s a 65.68% chance we’d see a difference this big or bigger just from random variation — so we have no evidence to conclude a real effect.

Usually one would define p = 0.05 as a threshold. Everything higher than that is a "random" change. And not related to the test (hence the PR)
