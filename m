From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Fri, 30 Aug 2024 17:25:49 +0000
Message-ID: <338264.c2322025136@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2322025136
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your perspective even without the additional context is valuable, because it tells me this probably does not clear the bar for needing to split the package further. I'm now leaning toward upgrading the existing package in place.

Bazel tends to do big feature development in minor versions while gating them behind flags that are disabled by default, and a lot of major version changes are simply flipping the flags to enable the feature by default, so minor versions can come with big feature updates on their own. It would be okay for us to have separate minor versions, I believe, if that were something we absolutely needed to do, but I'm more certain that we don't need to do it in this case.

I think a better fetcher might be a preferable solution in the long run simply because we care a lot more about the reproducibility of deps, but I thought it was more important to have a working Bazel 7.3 since we had to skip over 7.2. It's also possible that we see less volatility with the deps for this package in particular, but I am also thinking about a way forward for things like `buildBazelPackage` that have a prescribed-enough deps fetch that it should work out of the box for most people. This has been and continues to be a common pain point for building Bazel packages with nix, and a custom fetcher is probably optimal, but I'm afraid it will be a lot of work, and it is hard to have a good development loop for these gigantic FODs that are difficult or impossible to decompose.
