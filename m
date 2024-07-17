From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] gnucash: 5.6 -> 5.8
Date: Wed, 17 Jul 2024 01:05:50 +0000
Message-ID: <327459.c2232106350@nixpkgs.nixlore.dev>
In-Reply-To: <327459@nixpkgs.nixlore.dev>
References: <327459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327459#issuecomment-2232106350
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand your concerns. However, I still believe this change should be accepted for backporting.

GnuCash still has a lot of bugs, and  users (including myself) still run into crashes semi-regularly. Upstream bugfixes help a lot. The 5.7 changelog mentions three separate fixed crashes, as well as "Fix more memory leaks and use-after-frees."

Also, upstream treats the 5.x line as "stable". They mention it in their point release notes, and they announced deprecations that will be removed in a future 6.x line in the first [5.0 release](https://github.com/Gnucash/gnucash/releases/tag/5.0). Generally speaking, they have been good about keeping 5.x updates to bug fixes and minor improvements, rather than big feature additions.

Obviously they are not be perfect about catching every regression before release. Eg. on 5.6 they introduced a regression that we had to backport before it was released as part of 5.7. It may also be that I am not noticing regressions or workflow changes because my particular workflow was not affected.

One could also make the argument that we should be explicitly reviewing every bug fix and backporting those instead, but I do not have the capacity to do that currently, and presumably neither do the other nixpkgs gnucash maintainers based on their recent contribution history.

At the end of the day I do not have the commit bit, so anyone who feels strongly about this can go ahead and close or merge this PR, or discuss further if they feel the need.
