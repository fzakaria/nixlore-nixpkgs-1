From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3*: backport fix for armv7l, aarch64, riscv64
Date: Wed, 17 Jul 2024 09:41:28 +0000
Message-ID: <325218.c2232883004@nixpkgs.nixlore.dev>
In-Reply-To: <325218@nixpkgs.nixlore.dev>
References: <325218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325218#issuecomment-2232883004
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> conditionalized on cross to minimize rebuilds

Please make this sort of thing unconditional on staging after it's merged — unnecessarily conditionally applied patches lead to annoying problems in future — e.g. a patch no longer applying, but not being tested by the person doing the update, or in this case, the list of platforms used in the condition was non-exhaustive, so I just spent a lot of time chasing the same issue for s390.
