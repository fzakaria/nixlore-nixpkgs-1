From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Mon, 02 Jun 2025 05:02:31 +0000
Message-ID: <395169.c2928762922@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2928762922
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@simmsb Some things failed to build for me with your patch, which prevented a lot of other stuff from building:

`libarchive`

```
       > FAIL bsdtar_test (exit status: 1)
       >
       > ============================================================================
       > Testsuite summary for libarchive 3.7.8
       > ============================================================================
       > # TOTAL: 5
       > # PASS:  4
       > # SKIP:  0
       > # XFAIL: 0
       > # FAIL:  1
       > # XPASS: 0
       > # ERROR: 0
```

`ghc-binary-9.6.3`

```
       > # Work around #17418 on Darwin
       > if [ -e "/usr/bin/xattr" ]; then \
       >    "/usr/bin/xattr" -c -r "/nix/store/qm2yd3rpnjpk2b15yflccyxhszfz6g0i-ghc-binary-9.6.3/lib/ghc-9.6.3/bin"; \
       > fi
       > xattr: [Errno 13] Permission denied: '/nix/store/qm2yd3rpnjpk2b15yflccyxhszfz6g0i-ghc-binary-9.6.3/lib/ghc-9.6.3/bin/libiconv.dylib'
       > make: *** [Makefile:143: install_bin_libdir] Error 1
```

I confirmed that simply undoing your overlay results in everything building.
