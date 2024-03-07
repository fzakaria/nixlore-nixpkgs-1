From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: switch elfutils in for abandoned libelf
Date: Thu, 07 Mar 2024 20:57:53 +0000
Message-ID: <290034.c1984446124@nixpkgs.nixlore.dev>
In-Reply-To: <290034@nixpkgs.nixlore.dev>
References: <290034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290034#issuecomment-1984446124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One test is failing :/

``` 
 93/341 glib:glib+core / autoptr                                                        OK               0.13s   56 subtests passed
 94/341 glib:glib+core / regex                                                          ERROR            0.65s   killed by signal 6 SIGABRT
>>> MALLOC_CHECK_=2 MALLOC_PERTURB_=203 LD_LIBRARY_PATH=/build/glib-2.78.4/build/glib:/build/glib-2.78.4/glib/.libs G_TEST_SRCDIR=/build/glib-2.78.4/glib/tests G_ENABLE_DIAGNOSTIC=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 G_DEBUG=gc-friendly G_TEST_BUILDDIR=/build/glib-2.78.4/build/glib/tests UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/glib-2.78.4/build/glib/tests/regex
 95/341 glib:glib+core / shell                                                          OK               0.62s   51 subtests passed
 96/341 glib:glib+core / include                                                        OK               0.36s   1 subtests passed
 ```
