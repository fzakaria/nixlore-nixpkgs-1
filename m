From: "Harald Hoyer" <harald@hoyer.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbound: 1.19.0 -> 1.19.1
Date: Mon, 19 Feb 2024 12:07:05 +0000
Message-ID: <289952.patch.26af7b46deac@nixpkgs.nixlore.dev>
In-Reply-To: <289952@nixpkgs.nixlore.dev>
References: <289952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289952/commits/26af7b46deac8e6b2adc0911428ffb141eade664
X-GitHub-Login: haraldh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/NLnetLabs/unbound/releases/tag/release-1.19.1

This security release fixes two DNSSEC validation vulnerabilities:
CVE-2023-50387 (referred here as the KeyTrap vulnerability) and
CVE-2023-50868 (referred here as the NSEC3 vulnerability).

Also patched configure script with:
https://github.com/NLnetLabs/unbound/commit/59d98b9ef64e597c331c27160715d7a1b40c8638
Credits: @NickCao

Signed-off-by: Harald Hoyer <harald@hoyer.xyz>
---
 pkgs/tools/networking/unbound/default.nix     |  9 ++--
 .../unbound/use-pkg-config-protobuf-c.patch   | 44 +++++++++++++++++++
 2 files changed, 50 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/tools/networking/unbound/use-pkg-config-protobuf-c.patch

diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
index d2e657e4e13f..f3b9009fd225 100644
--- a/pkgs/tools/networking/unbound/default.nix
+++ b/pkgs/tools/networking/unbound/default.nix
@@ -51,13 +51,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unbound";
-  version = "1.19.0";
+  version = "1.19.1";
 
   src = fetchurl {
     url = "https://nlnetlabs.nl/downloads/unbound/unbound-${finalAttrs.version}.tar.gz";
-    hash = "sha256-qXUyRohUxhwt5IykFw3oVP07yVyAQ7sM+w/iZgWWZiQ=";
+    hash = "sha256-vB1Xbz3YRqBzmtxB/6pwJATGdn0rYILeufL5fLsko6k=";
   };
 
+  patches = [
+    ./use-pkg-config-protobuf-c.patch
+  ];
+
   outputs = [ "out" "lib" "man" ]; # "dev" would only split ~20 kB
 
   nativeBuildInputs =
@@ -97,7 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-libsodium=${symlinkJoin { name = "libsodium-full"; paths = [ libsodium.dev libsodium.out ]; }}"
   ] ++ lib.optionals withDNSTAP [
     "--enable-dnstap"
-    "--with-protobuf-c=${protobufc}"
   ] ++ lib.optionals withTFO [
     "--enable-tfo-client"
     "--enable-tfo-server"
diff --git a/pkgs/tools/networking/unbound/use-pkg-config-protobuf-c.patch b/pkgs/tools/networking/unbound/use-pkg-config-protobuf-c.patch
new file mode 100644
index 000000000000..f8e02cb67a15
--- /dev/null
+++ b/pkgs/tools/networking/unbound/use-pkg-config-protobuf-c.patch
@@ -0,0 +1,44 @@
+commit 59d98b9ef64e597c331c27160715d7a1b40c8638
+Author: Nick Cao <nickcao@nichi.co>
+Date:   Fri Jan 26 17:52:24 2024 -0500
+
+    Search for protobuf-c with pkg-config
+
+diff --git a/dnstap/dnstap.m4 b/dnstap/dnstap.m4
+index be8b40c4..a9202c11 100644
+--- a/dnstap/dnstap.m4
++++ b/dnstap/dnstap.m4
+@@ -30,15 +30,24 @@ AC_DEFUN([dt_DNSTAP],
+ 	  fi
+ 	  LDFLAGS="$LDFLAGS -L$withval/lib"
+ 	], [
+-	  # workaround for protobuf-c includes at old dir before protobuf-c-1.0.0
+-	  if test -f /usr/include/google/protobuf-c/protobuf-c.h; then
+-	    CFLAGS="$CFLAGS -I/usr/include/google"
+-	  else
+-	    if test -f /usr/local/include/google/protobuf-c/protobuf-c.h; then
+-	      CFLAGS="$CFLAGS -I/usr/local/include/google"
+-	      LDFLAGS="$LDFLAGS -L/usr/local/lib"
+-	    fi
+-	  fi
++      ifdef([PKG_CHECK_MODULES], [
++        PKG_CHECK_MODULES([PROTOBUFC], [libprotobuf-c], [
++          CFLAGS="$CFLAGS $PROTOBUFC_CFLAGS"
++          LIBS="$LIBS $PROTOBUFC_LIBS"
++        ], [
++          AC_MSG_ERROR([The protobuf-c package was not found with pkg-config. Please install protobuf-c!])
++        ])
++      ], [
++        # workaround for protobuf-c includes at old dir before protobuf-c-1.0.0
++        if test -f /usr/include/google/protobuf-c/protobuf-c.h; then
++          CFLAGS="$CFLAGS -I/usr/include/google"
++        else
++          if test -f /usr/local/include/google/protobuf-c/protobuf-c.h; then
++            CFLAGS="$CFLAGS -I/usr/local/include/google"
++            LDFLAGS="$LDFLAGS -L/usr/local/lib"
++          fi
++        fi
++      ])
+     ])
+     AC_SEARCH_LIBS([protobuf_c_message_pack], [protobuf-c], [],
+       AC_MSG_ERROR([The protobuf-c library was not found. Please install the development libraries for protobuf-c!]))
