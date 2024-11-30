From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] folly: remove `with lib;`
Date: Sat, 30 Nov 2024 14:18:22 +0000
Message-ID: <360437.patch.bfba0d1825ea@nixpkgs.nixlore.dev>
In-Reply-To: <360437@nixpkgs.nixlore.dev>
References: <360437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360437/commits/bfba0d1825ea8948e3e98d67c39a783b196344e8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fbb9ab5079a9269684c3d07edb355f992b462d77)
(cherry picked from commit 5705b45c48ac661106df502d0cb8d41596d65386)
---
 pkgs/by-name/fo/folly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index fe8ed68dc2c0..0508275b6d3f 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -112,10 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Open-source C++ library developed and used at Facebook";
     homepage = "https://github.com/facebook/folly";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     # 32bit is not supported: https://github.com/facebook/folly/issues/103
     platforms = [
       "x86_64-linux"
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-darwin"
       "aarch64-linux"
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       abbradar
       pierreis
     ];
