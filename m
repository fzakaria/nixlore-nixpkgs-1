From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: switch elfutils in for abandoned libelf
Date: Fri, 01 Mar 2024 22:57:58 +0000
Message-ID: <290034.c1974044078@nixpkgs.nixlore.dev>
In-Reply-To: <290034@nixpkgs.nixlore.dev>
References: <290034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290034#issuecomment-1974044078
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000: It's actually this test failure.

```
 94/341 glib:glib+core / regex                                                          ERROR            0.65s   killed by signal 6 SIGABRT
>>> MALLOC_CHECK_=2 MALLOC_PERTURB_=203 LD_LIBRARY_PATH=/build/glib-2.78.4/build/glib:/build/glib-2.78.4/glib/.libs G_TEST_SRCDIR=/build/glib-2.78.4/glib/tests G_ENABLE_DIAGNOSTIC=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 G_DEBUG=gc-friendly G_TEST_BUILDDIR=/build/glib-2.78.4/build/glib/tests UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/glib-2.78.4/build/glib/tests/regex
```

I also reproduce this on staging without my patch right now. Must be a recent regression.

Indeed it is: https://github.com/NixOS/nixpkgs/pull/289362

https://gitlab.gnome.org/GNOME/glib/-/commit/cce3ae98a2c1966719daabff5a4ec6cf94a846f6
