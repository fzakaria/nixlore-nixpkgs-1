From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Wed, 17 Jul 2024 11:07:38 +0000
Message-ID: <326819.c2233043028@nixpkgs.nixlore.dev>
In-Reply-To: <326819@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#issuecomment-2233043028
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All packages I mentioned in the last PR as well as the ones you suggested on Matrix (in total: ffmpeg, fish, lix, nginx, nsncd, openssh, polkit, postgresql_16, python3Packages.scipy, tmux) have been built now on the latest state. LLVM builds now, and the following failures have been observed:
* `lix` still fails the tests because they segfault, disabling `shadowstack` hardening works around.
* `postgresql_16` has a very non-informative test suite failure that is **not** worked around by disabling `shadowstack`:
  ```
  not ok 199   + xml                                      1339 ms
  ```
* The `python3Packages.pytest-timeout` and `python3Packages.pytest-xdist` tests have exhibited flakiness, but the root cause may be race conditions exposed by high system load instead of something shadow stack-related (as they did build successfully on a second try).

No other build failures have been observed, in particular `python3Packages.execnet` succeeds now without further changes.
