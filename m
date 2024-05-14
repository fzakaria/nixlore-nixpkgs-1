From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Tue, 14 May 2024 23:44:46 +0000
Message-ID: <311198.c2111335332@nixpkgs.nixlore.dev>
In-Reply-To: <311198@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#issuecomment-2111335332
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but yeah we need to be sure what locking means, so far I've understood that we want to keep using `bsdbb3` if we're using Python 3.9 or older.

And if we're using much recent Python versions, we should prefer `berkeleydb` if supported, else if the package doesn't support `berkeleydb`, we probably mark it as broken for recent Python version (3.10+)

I've reverted the change because I think for one PR updating 3 packages, might not be the best move as well as the fact that there might be custom logic needed to have the behavior of locking bsddb3 for Python 3.9 (and older), maybe I'll split 3 commits for each packages addition/updates, right now this is not okay.

You're correct to be careful for not breaking things, I was waiting if any of the maintainers from the `gramps` package could tell us if it supports or not `berkeleydb`, if there was no answer, I'd probably dig into it and if it breaks, would probably leave it as it was.
