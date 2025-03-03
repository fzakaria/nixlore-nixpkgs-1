From: "GiggleSquid" <jack.connors@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridcoin-research: add package options for `withGui` `withQrencode` `withUpnp`, and enable `doCheck`
Date: Mon, 03 Mar 2025 05:39:04 +0000
Message-ID: <386599.patch.a8fce5e65320@nixpkgs.nixlore.dev>
In-Reply-To: <386599@nixpkgs.nixlore.dev>
References: <386599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386599/commits/a8fce5e6532090410c141f865af5dc36251748d1
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gridcoin-research: add package options for `withGui` `withQrencode` `withUpnp`, and enable `doCheck`
---
 .../blockchains/gridcoin-research/default.nix | 59 +++++++++++++------
 1 file changed, 40 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/blockchains/gridcoin-research/default.nix b/pkgs/applications/blockchains/gridcoin-research/default.nix
index 011c3a76818e..a74d87505c41 100644
--- a/pkgs/applications/blockchains/gridcoin-research/default.nix
+++ b/pkgs/applications/blockchains/gridcoin-research/default.nix
@@ -16,6 +16,10 @@
   libtool,
   miniupnpc,
   hexdump,
+
+  withGui ? true,
+  withQrencode ? withGui,
+  withUpnp ? false,
 }:
 
 stdenv.mkDerivation rec {
@@ -31,33 +35,50 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
-    wrapQtAppsHook
     autoreconfHook
     libtool
     hexdump
-  ];
+  ] ++ lib.optionals withGui [ wrapQtAppsHook ];
 
-  buildInputs = [
-    qttools
-    qtbase
-    qrencode
-    libevent
-    libzip
-    openssl
-    boost
-    miniupnpc
-    curl
-  ];
+  buildInputs =
+    [
+      libevent
+      libzip
+      openssl
+      boost
+      curl
+    ]
+    ++ lib.optionals withGui [
+      qtbase
+      qttools
+    ]
+    ++ lib.optionals withQrencode [
+      qrencode
+    ]
+    ++ lib.optionals withUpnp [
+      miniupnpc
+    ];
 
-  configureFlags = [
-    "--with-gui=qt5"
-    "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
-    "--with-qrencode"
-    "--with-boost-libdir=${boost.out}/lib"
-  ];
+  configureFlags =
+    [
+      "--with-boost-libdir=${boost.out}/lib"
+    ]
+    ++ lib.optionals withGui [
+      "--with-gui=qt5"
+      "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
+    ]
+    ++ lib.optionals withQrencode [
+      "--with-qrencode"
+    ]
+    ++ lib.optionals withUpnp [
+      "--with-miniupnpc"
+      "--enable-upnp-default"
+    ];
 
   enableParallelBuilding = true;
 
+  doCheck = true;
+
   meta = with lib; {
     description = "POS-based cryptocurrency that rewards users for participating on the BOINC network";
     longDescription = ''
