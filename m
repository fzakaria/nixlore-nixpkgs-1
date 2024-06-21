From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cc-wrapper: add support for `hardbackedgecfi` hardening flag on x86_64 & aarch64
Date: Fri, 21 Jun 2024 19:52:21 +0000
Message-ID: <320597.c2183364511@nixpkgs.nixlore.dev>
In-Reply-To: <320597@nixpkgs.nixlore.dev>
References: <320597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320597#issuecomment-2183364511
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried building a few important packages (fish, lix, nginx, nsncd, openssh, polkit, postgresql_16, tmux) on an x86 machine. This uncovered the following breakages:

* libxcrypt (worked around by disabling hardbackedgecfi)
```
./build-aux/m4-autogen/test-driver: line 112:  8472 Aborted                 (core dumped) "$@" >> "$log_file" 2>&1
FAIL: test/explicit-bzero
```
* pcre (same as above, worked around by disabling hardbackedgecfi)
* execnet (same as above, interestingly disabling hardbackedgecfi and stackclashprotection does *not* work around, so I disabled the "test_channel_timeouterror" and "test_threadpool" tests instead)
* llvm (same as above, worked around by disabling hardbackedgecfi)
* lix (worked around by disabling hardbackedgecfi)
```
1/3 lix:check / libutil-unit-tests  FAIL            0.35s   killed by signal 11 SIGSEGV
```
