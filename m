From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: prevent runtime references via __FILE__ but in a reversible manner
Date: Wed, 31 Jan 2024 13:33:14 +0000
Message-ID: <279455.c1919112291@nixpkgs.nixlore.dev>
In-Reply-To: <279455@nixpkgs.nixlore.dev>
References: <279455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279455#issuecomment-1919112291
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that gets me confused is that originally `__FILE__` mangling was expected to be applied to only `-fmacro-prefix-map=`, but not `-fdebug-prefix-map=` (which this PR tries to rectify) and not `-fprofile-prefix-map=` (which I presume breaks `gcovr`).

This probably comes from the fact that ` if (maps == macro_prefix_maps)` is incorrect when `macro_prefix_maps == NULL` and `debug_prefix_maps` with `profile_prefix_maps` are `NULL` which aliases them by accident.

I'll try to come up with something that only affects `-fmacro-prefix-map=`. That should repair both debugging and profiling info.
