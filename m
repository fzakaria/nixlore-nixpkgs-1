From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Mon, 29 Jul 2024 05:35:35 +0000
Message-ID: <330477.c2254982579@nixpkgs.nixlore.dev>
In-Reply-To: <330477@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#issuecomment-2254982579
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I found out that the suscan update wasn't really an update - upstream only decided to tag the same revision that we used as v0.3.0 . Makes the expression nicer, but of course it won't solve the zlib issue.

I fixed the expression to use `rev = "v${version}";`. And I won't make an effort to fix that. It is barely related to this update, and I can't fix that without _my_ hands on a Darwin machine. I also expect Darwin users to experience this issue in the next channel update (if there are Darwin users that use this package).

I'll give a few days for the maintainers of `suscan` to respond, and I'll merge this in a few days.
