From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] Julia 1.10 fixes
Date: Mon, 08 Jul 2024 10:46:33 +0000
Message-ID: <325503.r2162940980@nixpkgs.nixlore.dev>
In-Reply-To: <325503@nixpkgs.nixlore.dev>
References: <325503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325503#pullrequestreview-2162940980
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I opened this due to a request on #324654.

Hopefully this is valid to backport. Technically it might not be fully backwards-compatible, because it contains a bump of the Julia packages registry, which could conceivably cause some package that worked before to fail after this change. However, I run tests on these updates and we're currently above 99% pass rate for the top 1000 most popular packages, so I think such breakage, if it exists, will be minimal. I believe backporting this fixes more packages than it could possibly break (such as the package causing #324654).

This caveat only applies to commit [1c66ca5](https://github.com/NixOS/nixpkgs/pull/325503/commits/1c66ca59c9320a1b01e7e033408545573270f7f2); the other two are unambiguously good/neutral to backport.

Reviewed-by: thomasjm <thomasjm@users.noreply.github.com>
