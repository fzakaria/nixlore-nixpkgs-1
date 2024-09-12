From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dogecoind: apply nixfmt
Date: Thu, 12 Sep 2024 05:16:26 +0000
Message-ID: <341302.patch.c256b5c6b3ee@nixpkgs.nixlore.dev>
In-Reply-To: <341302@nixpkgs.nixlore.dev>
References: <341302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341302/commits/c256b5c6b3ee852fc68938ea152fdce9c3faf09e
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/dogecoin/default.nix          | 77 +++++++++++++++----
 1 file changed, 61 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/blockchains/dogecoin/default.nix b/pkgs/applications/blockchains/dogecoin/default.nix
index 6f031dbde034..86c6d1d21c35 100644
--- a/pkgs/applications/blockchains/dogecoin/default.nix
+++ b/pkgs/applications/blockchains/dogecoin/default.nix
@@ -1,10 +1,30 @@
-{ lib, stdenv , fetchFromGitHub
-, pkg-config, autoreconfHook
-, db5, openssl, boost, zlib, miniupnpc, libevent
-, protobuf, qtbase ? null
-, wrapQtAppsHook ? null, qttools ? null, qmake ? null, qrencode
-, withGui, withUpnp ? false, withUtils ? true, withWallet ? true
-, withZmq ? true, zeromq, util-linux ? null, Cocoa ? null }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  autoreconfHook,
+  db5,
+  openssl,
+  boost,
+  zlib,
+  miniupnpc,
+  libevent,
+  protobuf,
+  qtbase ? null,
+  wrapQtAppsHook ? null,
+  qttools ? null,
+  qmake ? null,
+  qrencode,
+  withGui,
+  withUpnp ? false,
+  withUtils ? true,
+  withWallet ? true,
+  withZmq ? true,
+  zeromq,
+  util-linux ? null,
+  Cocoa ? null,
+}:
 
 stdenv.mkDerivation rec {
   pname = "dogecoin" + lib.optionalString (!withGui) "d";
@@ -21,20 +41,40 @@ stdenv.mkDerivation rec {
     export LRELEASE=${lib.getDev qttools}/bin/lrelease
   '';
 
-  nativeBuildInputs = [ pkg-config autoreconfHook util-linux ]
-    ++ lib.optionals withGui [ wrapQtAppsHook qttools ];
+  nativeBuildInputs =
+    [
+      pkg-config
+      autoreconfHook
+      util-linux
+    ]
+    ++ lib.optionals withGui [
+      wrapQtAppsHook
+      qttools
+    ];
 
-  buildInputs = [ openssl protobuf boost zlib libevent ]
-    ++ lib.optionals withGui [ qtbase qrencode ]
+  buildInputs =
+    [
+      openssl
+      protobuf
+      boost
+      zlib
+      libevent
+    ]
+    ++ lib.optionals withGui [
+      qtbase
+      qrencode
+    ]
     ++ lib.optionals withUpnp [ miniupnpc ]
     ++ lib.optionals withWallet [ db5 ]
     ++ lib.optionals withZmq [ zeromq ]
     ++ lib.optionals stdenv.isDarwin [ Cocoa ];
 
-  configureFlags = [
-    "--with-incompatible-bdb"
-    "--with-boost-libdir=${boost.out}/lib"
-  ] ++ lib.optionals (!withGui) [ "--with-gui=no" ]
+  configureFlags =
+    [
+      "--with-incompatible-bdb"
+      "--with-boost-libdir=${boost.out}/lib"
+    ]
+    ++ lib.optionals (!withGui) [ "--with-gui=no" ]
     ++ lib.optionals (!withUpnp) [ "--without-miniupnpc" ]
     ++ lib.optionals (!withUtils) [ "--without-utils" ]
     ++ lib.optionals (!withWallet) [ "--disable-wallet" ]
@@ -52,7 +92,12 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://www.dogecoin.com/";
     license = licenses.mit;
-    maintainers = with maintainers; [ edwtjo offline cleverca22 craigem ];
+    maintainers = with maintainers; [
+      edwtjo
+      offline
+      cleverca22
+      craigem
+    ];
     platforms = platforms.unix;
     broken = withGui;
   };
