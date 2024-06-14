From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages, R: R 4.3.3 -> 4.4.1 and bump rPackages
Date: Fri, 14 Jun 2024 10:11:06 +0000
Message-ID: <315015.c2167703566@nixpkgs.nixlore.dev>
In-Reply-To: <315015@nixpkgs.nixlore.dev>
References: <315015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315015#issuecomment-2167703566
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I am not sure the ABI suggestion definitely helps. If you run the minimized tastcase under `valgrind --trace-children=yes`, both the ABI and the API mode report invalid reads when invoking callbacks. But it might be a good enough workaround while we wait for an upstream fix.

In fact, the same valgrind errors show up at 5b706ee48ae0, which is the first Nixpkgs commit at which `rpy2` builds under Python 3.10 (I can't check Python 3.9 and below, because the valgrind output is a lot messier even for good Python scripts).

Edit: I think using `R_tryCatchError` with Python callbacks as `rpy2` does is just broken, regardless of {Python, cffi, R, rpy2} version. See https://github.com/rpy2/rpy2/issues/1111#issuecomment-2170593990 for more details.
