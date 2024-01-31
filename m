From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.38-27 -> 2.38-44 and patch for glibc possible memory corruption in qsort()
Date: Wed, 31 Jan 2024 18:05:42 +0000
Message-ID: <285050.r1854488037@nixpkgs.nixlore.dev>
In-Reply-To: <285050@nixpkgs.nixlore.dev>
References: <285050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285050#pullrequestreview-1854488037
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The related patch seems to be missing in https://sourceware.org/git/?p=glibc.git;a=log;h=refs/heads/release/2.38/master

Not surprised given that glibc doesn't seem to consider this a security issue given what I read in https://www.qualys.com/2024/01/30/qsort.txt:

> This memory corruption in the GNU C Library through the qsort function is
invoked by an application passing a non-transitive comparison function, which
is undefined according to POSIX and ISO C standards.  As a result, we are of
the opinion that the resulting CVE, if any, should be assigned to any such
calling applications and subsequently fixed by passing a valid comparison
function to qsort and not to glibc.  We however acknowledge that this is a
quality of implementation issue and we fixed this in a recent refactor of
qsort.  We would like to thank Qualys for sharing their findings and helping
us validate our recent changes to qsort.

That said @LeSuisse would you mind rebasing against staging-next? This is a vulnerability that is OK to fast-track I think.
