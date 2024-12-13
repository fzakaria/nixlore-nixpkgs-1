From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megacmd: add ffmpeg and freeimage support; add darwin support
Date: Fri, 13 Dec 2024 10:16:05 +0000
Message-ID: <362308.c2541090212@nixpkgs.nixlore.dev>
In-Reply-To: <362308@nixpkgs.nixlore.dev>
References: <362308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362308#issuecomment-2541090212
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is forcing GCC instead of Clang necessary to fix something or demanded by upstream, or would using the default be fine?

The following builds just fine with the regular `stdenv` for me:

```patch
diff --git a/pkgs/by-name/me/megacmd/fix-darwin.patch b/pkgs/by-name/me/megacmd/fix-darwin.patch
index 12f0733f91a1..e46d8d99b9b4 100644
--- a/pkgs/by-name/me/megacmd/fix-darwin.patch
+++ b/pkgs/by-name/me/megacmd/fix-darwin.patch
@@ -6,7 +6,7 @@
  
 +if DARWIN
 +AM_LIBTOOLFLAGS="--tag=CXX"
-+AM_CPPFLAGS+=-I$(top_srcdir)/include/mega/osx
++AM_CPPFLAGS+=-I$(top_srcdir)/sdk/include/mega/osx -I$(top_srcdir)/include/mega/osx
 +endif
 +
  if WIN32
@@ -25,7 +25,7 @@
  
 +if DARWIN
 +AM_LIBTOOLFLAGS="--tag=CXX"
-+AM_CPPFLAGS+=-I$(top_srcdir)/include/mega/osx
++AM_CPPFLAGS+=-I$(top_srcdir)/sdk/include/mega/osx -I$(top_srcdir)/include/mega/osx
 +endif
 +
  if WIN32
diff --git a/pkgs/by-name/me/megacmd/package.nix b/pkgs/by-name/me/megacmd/package.nix
index 53a5159e7cc8..59acd25766d1 100644
--- a/pkgs/by-name/me/megacmd/package.nix
+++ b/pkgs/by-name/me/megacmd/package.nix
@@ -8,7 +8,6 @@
   fetchFromGitHub,
   ffmpeg,
   freeimage,
-  gcc-unwrapped,
   icu,
   libmediainfo,
   libraw,
@@ -19,7 +18,6 @@
   pkg-config,
   readline,
   sqlite,
-  darwin,
   withFreeImage ? false, # default to false because freeimage is insecure
 }:
 
@@ -58,10 +56,9 @@ stdenv.mkDerivation {
     [
       c-ares
       cryptopp
-      curl.dev
+      curl
       ffmpeg
       icu
-      gcc-unwrapped
       libmediainfo
       libraw
       libsodium
@@ -72,16 +69,7 @@ stdenv.mkDerivation {
       sqlite
     ]
     ++ lib.optionals withFreeImage [ freeimage ]
-    ++ lib.optionals stdenv.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        CoreFoundation
-        CoreServices
-        SystemConfiguration
-        Cocoa
-        DiskArbitration
-      ]
-    );
+    ;
 
   configureFlags = [
     "--disable-curl-checks"

```
