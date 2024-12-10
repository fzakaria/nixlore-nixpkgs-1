From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lnav: add prql support
Date: Tue, 10 Dec 2024 14:57:55 +0000
Message-ID: <349284.c2531890776@nixpkgs.nixlore.dev>
In-Reply-To: <349284@nixpkgs.nixlore.dev>
References: <349284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349284#issuecomment-2531890776
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into the issue of `lnav` being broken on aarch64-darwin and found this PR.

As you can see above, aarch64-darwin works with this PR, but x86_64 fails with this error:

```
lnav-x86_64-darwin> readline_curses.cc:847:9: error: use of undeclared identifier 'ptsname_r'; did you mean 'ttyname_r'?
lnav-x86_64-darwin>     if (ptsname_r(
lnav-x86_64-darwin>         ^~~~~~~~~
lnav-x86_64-darwin>         ttyname_r
lnav-x86_64-darwin> /nix/store/6fb3yzhx0dlhzjk8s1mwkmn505yqbmmb-apple-sdk-10.12.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/unistd.h:488:6: note: 'ttyname_r' declared here
lnav-x86_64-darwin> int      ttyname_r(int, char *, size_t) __DARWIN_ALIAS(ttyname_r);
lnav-x86_64-darwin>          ^
lnav-x86_64-darwin> 1 error generated.
lnav-x86_64-darwin> make[3]: *** [Makefile:1675: readline_curses.o] Error 1
lnav-x86_64-darwin> make[3]: *** Waiting for unfinished jobs....
lnav-x86_64-darwin> make[3]: Leaving directory '/private/tmp/nix-build-lnav-0.12.3.drv-1/source/src'
lnav-x86_64-darwin> make[2]: *** [Makefile:1708: all-recursive] Error 1
lnav-x86_64-darwin> make[2]: Leaving directory '/private/tmp/nix-build-lnav-0.12.3.drv-1/source/src'
lnav-x86_64-darwin> make[1]: *** [Makefile:1344: all] Error 2
lnav-x86_64-darwin> make[1]: Leaving directory '/private/tmp/nix-build-lnav-0.12.3.drv-1/source/src'
lnav-x86_64-darwin> make: *** [Makefile:522: all-recursive] Error 1
```

This comes from the 10.12 macOS SDK, so the `darwinMinVersionHook` won't help here (that sets the minimum deployment target, not the SDK), you'll need this:

```diff
diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
index 628703a6e50a..1cbe887b1f07 100644
--- a/pkgs/by-name/ln/lnav/package.nix
+++ b/pkgs/by-name/ln/lnav/package.nix
@@ -19,7 +19,7 @@
   cargo,
   rustPlatform,
   rustc,
-  darwinMinVersionHook,
+  apple-sdk_11,
 }:
 
 stdenv.mkDerivation rec {
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
       libarchive
     ]
     ++ lib.optionals stdenv.isDarwin [
-      (darwinMinVersionHook "10.13")
+      apple-sdk_11
     ]
     ++ lib.optionals (!stdenv.isDarwin) [
       gpm
```
