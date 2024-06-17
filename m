From: "amiryal" <amiryal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build sphinxsearch using the old c++98 standard
Date: Mon, 17 Jun 2024 09:21:04 +0000
Message-ID: <320492.c2172845430@nixpkgs.nixlore.dev>
In-Reply-To: <320492@nixpkgs.nixlore.dev>
References: <320492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320492#issuecomment-2172845430
X-GitHub-Login: amiryal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current issue that I am facing on Apple M1 hardware, which prompted this PR, is:

```
error: builder for '/nix/store/r47mdk083hnqqnx41chw1y6v22c9map7-sphinxsearch-2.2.11.drv' failed with exit code 2;
       last 10 log lines:
       > sphinx.cpp:23569:3: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
       >                 register int iWordLen = iLen;
       >                 ^~~~~~~~~
       > fatal error: too many errors emitted, stopping now [-ferror-limit=]
       > 20 errors generated.
       > make[2]: *** [Makefile:396: sphinx.o] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-sphinxsearch-2.2.11.drv-0/sphinx-2.2.11-release/src'
       > make[1]: *** [Makefile:244: all] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-sphinxsearch-2.2.11.drv-0/sphinx-2.2.11-release/src'
       > make: *** [Makefile:331: all-recursive] Error 1
```

I could simply add `-Wno-register` and call it a day, but `-std=c++98` seems more sustainable going forward.
