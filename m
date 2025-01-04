From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.dnsperf`
Date: Sat, 04 Jan 2025 12:59:02 +0000
Message-ID: <370498.c2571281290@nixpkgs.nixlore.dev>
In-Reply-To: <370498@nixpkgs.nixlore.dev>
References: <370498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370498#issuecomment-2571281290
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not sure if i'm doing something wrong, but this doesn't happen when building regular `dnsperf`, so i don't think it's the gcc issue

`pkgsStatic` uses musl right? i found https://github.com/DNS-OARC/dnsperf/issues/265, so i'm not sure it works with musl out of the box?

the bit that gets flagged about the return type, `stderror_r`, looks like it does [return int on non GNU](https://www.man7.org/linux/man-pages/man3/strerror.3.html):

```
int strerror_r(int errnum, char buf[.buflen], size_t buflen);
                      /* XSI-compliant */

char *strerror_r(int errnum, char buf[.buflen], size_t buflen);
                      /* GNU-specific */
```

but even though the check is made with `(_POSIX_C_SOURCE >= 200112L) && ! _GNU_SOURCE` (amongst others), it still tries to pick the GNU version

anyways, alpine has a [patch](https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/testing/dnsperf/musl-perf_strerror_r.patch) that takes away the conditional, so would it make sense to apply that if `stdenv.hostPlatform.isStatic`?

(of course, `pkgsStatic` shouldn't imply musl https://github.com/NixOS/nixpkgs/issues/196329, so maybe there's a better way of detecting that?)

EDIT: i think `stdenv.hostPlatform.isMusl` could work
