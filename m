From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix, use pep517 builder
Date: Wed, 10 Jul 2024 09:30:47 +0000
Message-ID: <325935.c2220012971@nixpkgs.nixlore.dev>
In-Reply-To: <325935@nixpkgs.nixlore.dev>
References: <325935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325935#issuecomment-2220012971
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, both of the patches are actually pretty trivial: I didn't look at it in great detail, but I believe the largest segment of code is the `importlib` fixes, which are just slightly adapted copies of the `imp.py` code from the Python standard library from a version prior to Python 3.12. I think it's fair to say those bits are actually PSL2-licensed, if they're non-trivial enough to be eligible for copyright protection (surely, but you know, IANAL and all that.) I guess whether parts of the patches are MIT as the pynose fork was licensed, PSL2 as the substantial bit of code that was copied from, or LGPL as a derivative work of the original nose project, it pretty much doesn't matter, since I believe all of those licenses are GPL-compatible. I think we're probably OK.

That said, if we have too much cold feet over it, I'm happy to pivot towards #325968 where I make a fully independent patch. It has the advantage that I started on it before finding the other patch, so it is legitimately different, although the truth is that they're going to be similar no matter what since it's the same idea. The only strong disadvantage is that I'm sure my patch is not complete yet.

No issue for me either way. I've been running a nixpkgs-review run over night and all seems to be well with this patch by Michael Mintz. I haven't checked every single failure, but of them I have yet to see a failure that hasn't already existed on `master`.
