From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cpm-cmake: remove a with lib from meta
Date: Sat, 09 Nov 2024 01:10:15 +0000
Message-ID: <354654.patch.7d627de21ba2@nixpkgs.nixlore.dev>
In-Reply-To: <354654@nixpkgs.nixlore.dev>
References: <354654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354654/commits/7d627de21ba2b854c4b9510627d88cb2e85c282b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpm-cmake/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cp/cpm-cmake/package.nix b/pkgs/by-name/cp/cpm-cmake/package.nix
index cb095ea37827..dbf54de2a448 100644
--- a/pkgs/by-name/cp/cpm-cmake/package.nix
+++ b/pkgs/by-name/cp/cpm-cmake/package.nix
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/cpm-cmake/CPM.cmake";
     description = "CMake's missing package manager";
     longDescription = ''
@@ -42,8 +42,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       CMake's FetchContent module that adds version control, caching, a
       simple API and more.
     '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ pandapip1 ];
-    platforms = platforms.all;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    platforms = lib.platforms.all;
   };
 })
