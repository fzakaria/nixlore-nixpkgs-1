From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgsStatic.toybox: fix linux build
Date: Fri, 04 Jul 2025 08:09:03 +0000
Message-ID: <422330.patch.bd5c4ca1c0b3@nixpkgs.nixlore.dev>
In-Reply-To: <422330@nixpkgs.nixlore.dev>
References: <422330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422330/commits/bd5c4ca1c0b3a57599534cbf27b65ca1e0309259
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toybox/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/toybox/package.nix b/pkgs/by-name/to/toybox/package.nix
index f7ba1ff78cb2..158f2baebceb 100644
--- a/pkgs/by-name/to/toybox/package.nix
+++ b/pkgs/by-name/to/toybox/package.nix
@@ -64,8 +64,16 @@ stdenv.mkDerivation rec {
     make oldconfig
   '';
 
+  hardeningDisable = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic) [
+    # breaks string.h header in musl
+    "fortify"
+  ];
+
   makeFlags =
-    [ "PREFIX=$(out)/bin" ]
+    [
+      "PREFIX=$(out)/bin"
+      "CC=${stdenv.cc.targetPrefix}cc"
+    ]
     ++ optionals (enableStatic && !stdenv.hostPlatform.isDarwin) [
       "LDFLAGS=--static"
     ];
