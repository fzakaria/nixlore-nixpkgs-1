From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: do not forcibly disable rustc parallelism
Date: Thu, 14 Dec 2023 07:43:16 +0000
Message-ID: <274135.r1781217525@nixpkgs.nixlore.dev>
In-Reply-To: <274135@nixpkgs.nixlore.dev>
References: <274135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274135#pullrequestreview-1781217525
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I followed git blame a bit - this has been set to a *static* value due to nondeterminism if using NIX_BUILD_CORES in https://github.com/NixOS/nixpkgs/pull/170981.

The discussion in that same PR mentions the following too:

> the difference between codegen-units=1 and codegen-units=16 was a bit less than a factor of 2 of build time on my 24-core machine

It also links to https://github.com/NixOS/nixpkgs/issues/130309#issuecomment-897991961, which prefers 1 due to performance of the resulting binary.

Your PR description "[…] cripples all parallelism […]" suggests a much higher compilation performance penalty.

I'm also not sure about the implications on runtime performance in real-world scenarios. Do you have any numbers to back both things up?
