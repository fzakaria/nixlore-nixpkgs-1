From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 08:05:56 +0000
Message-ID: <265935.c1801278974@nixpkgs.nixlore.dev>
In-Reply-To: <265935@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#issuecomment-1801278974
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You moved it into a if block triggered only by !atLeast11 && stdenv.cc.isClang. So for any build which is is7 but doesn't trigger those conditions, the derivation will now contain NIX_CFLAGS_COMPILE=null whereas before it contained NIX_CFLAGS_COMPILE="". That's why you're getting non-Darwin rebuilds.

It wasn’t so much about refactoring as it was my not seeing a better way at the time to make sure I wasn’t replacing the value when both conditions are met. Well, thinking about it some more, there are ways to do it, but not needing the commit at all now is better.

> This is likely our last merge of staging-next before the release, so if we screw up here there is no second chance.

Yeah. I’ve been trying to fix as much of the clang 16 fallout as I can before then. If it the update has to be reverted, that’s not a problem, but it would be preferable to get it in, so Darwin isn’t stuck on an old stack for another release. That would let us start working towards improving the SDK situation.
