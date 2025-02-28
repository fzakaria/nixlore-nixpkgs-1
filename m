From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: add multiple URLs for fetching SDK
Date: Fri, 28 Feb 2025 19:35:22 +0000
Message-ID: <385650.c2691408544@nixpkgs.nixlore.dev>
In-Reply-To: <385650@nixpkgs.nixlore.dev>
References: <385650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385650#issuecomment-2691408544
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks sensible in principle, but you’ve omitted the Apple URL for `apple-sdk_14` and the Wayback Machine URL for `apple-sdk_15`; can you explain why? Especially the latter, as that is one we actively expect to become broken soon.

This should probably be backported to 24.11 if it’s merged (manually, as the available SDKs differ between the branches).

> I'm in favor of this change (I'm not confident in the legality of archiving the SDK and don't want to put that burden on the Internet Archive TBH).

I think this would be far more of a concern for cache.nixos.org than the Wayback Machine which intentionally archives copyrighted material with abandon…

> I'd go a step further and have the archive links be the fallbacks even, let Apple be responsible for the bandwidth of their own product.

I’m okay with this. The Apple links are the “canonical” ones, after all. However I’m not sure how the bootstrap `fetchurl` will behave when the Apple links inevitably die. If it behaves worse with the Apple links first, we should probably leave them second. (I forget if the ordering matters. If it just randomly load‐balances, and doesn’t handle failures gracefully, then maybe we shouldn’t merge this at all.)

(In practice it’s almost exclusively Hydra that actually makes these requests, and cache.nixos.org shoulders the vast majority of the bandwidth burden. Relatedly, do you know why you’re ending up fetching the SDKs yourself, @classic-ally? If you have substituters enabled then they should basically always be downloaded from the cache.)
