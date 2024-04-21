From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-scas: fix build if clang
Date: Sun, 21 Apr 2024 22:35:36 +0000
Message-ID: <305821.c2068230392@nixpkgs.nixlore.dev>
In-Reply-To: <305821@nixpkgs.nixlore.dev>
References: <305821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305821#issuecomment-2068230392
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would just delay the inevitable for a while. It's the upstream project that's broken here, but we have two options:

1. Set `-std=c89` while compiling to likely get the previous behaviour.
2. Fix the upstream to add `#include <strings.h>` in [expression.c](https://github.com/KnightOS/scas/blob/master/common/expression.c)

Since this applies to all systems in practice, it may be best to raise a PR upstream adding that header and then include it as a patch in nixpkgs, until a new version is released.
