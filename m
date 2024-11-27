From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Internal compiler error (Segmentation fault) in GCC when building z3, qtwebengine
Date: Wed, 27 Nov 2024 14:44:45 +0000
Message-ID: <355935.c2504059028@nixpkgs.nixlore.dev>
In-Reply-To: <355935@nixpkgs.nixlore.dev>
References: <355935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355935#issuecomment-2504059028
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[posting here the same thing as in matrix]

If the crashes are non-deterministic it might be hardware failure. I'd suggest running memtest just in case.

For example `cp_gimplify_expr()` is a conversion from C++ frontend representation to GIMPLE. Those should crash all the time if they go wrong. Other crashes are in other subsystems, like `unify_nodes()` or `compute_fn_summary()`. Them all being `SIGSEGV`s is suspicious (usually `gcc` internal asserts and produces slightly more meaning ful errors).

Thus I would explore hardware stability angle.
