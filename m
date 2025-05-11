From: "Gregor Pogacnik" <grega@pogacnik.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcoind: make pkgsStatic.bitcoind work again on linux
Date: Sun, 11 May 2025 23:13:33 +0000
Message-ID: <406294.patch.0d4dde09ed20@nixpkgs.nixlore.dev>
In-Reply-To: <406294@nixpkgs.nixlore.dev>
References: <406294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406294/commits/0d4dde09ed20da450672556209346059923cf054
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Pavol Rusnak <pavol@rusnak.io>
---
 pkgs/applications/blockchains/bitcoin/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
index 09d0be9bc458..818feda76efa 100644
--- a/pkgs/applications/blockchains/bitcoin/default.nix
+++ b/pkgs/applications/blockchains/bitcoin/default.nix
@@ -22,6 +22,7 @@
   nixosTests,
   withGui,
   withWallet ? true,
+  enableTracing ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isStatic,
 }:
 
 let
@@ -61,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
       zeromq
       zlib
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isLinux) [ libsystemtap ]
+    ++ lib.optionals enableTracing [ libsystemtap ]
     ++ lib.optionals withWallet [ sqlite ]
     # building with db48 (for legacy descriptor wallet support) is broken on Darwin
     ++ lib.optionals (withWallet && !stdenv.hostPlatform.isDarwin) [ db48 ]
@@ -98,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "WITH_ZMQ" true)
       # building with db48 (for legacy wallet support) is broken on Darwin
       (lib.cmakeBool "WITH_BDB" (withWallet && !stdenv.hostPlatform.isDarwin))
-      (lib.cmakeBool "WITH_USDT" (stdenv.hostPlatform.isLinux))
+      (lib.cmakeBool "WITH_USDT" enableTracing)
     ]
     ++ lib.optionals (!finalAttrs.doCheck) [
       (lib.cmakeBool "BUILD_TESTS" false)
@@ -112,6 +113,10 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "BUILD_GUI" true)
     ];
 
+  NIX_LDFLAGS = lib.optionals (
+    stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic
+  ) "-levent_core";
+
   nativeCheckInputs = [ python3 ];
 
   doCheck = true;
