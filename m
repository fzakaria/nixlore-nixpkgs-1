From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] krusader: remove with lib
Date: Fri, 21 Feb 2025 15:22:38 +0000
Message-ID: <383971.patch.6fadeb200b13@nixpkgs.nixlore.dev>
In-Reply-To: <383971@nixpkgs.nixlore.dev>
References: <383971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383971/commits/6fadeb200b13c57532a3215c5ad039e098b4296d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/krusader/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/file-managers/krusader/default.nix b/pkgs/applications/file-managers/krusader/default.nix
index e11d3f71af89..6e2f8f125c2f 100644
--- a/pkgs/applications/file-managers/krusader/default.nix
+++ b/pkgs/applications/file-managers/krusader/default.nix
@@ -1,6 +1,6 @@
 {
-  mkDerivation,
   lib,
+  stdenv,
   fetchurl,
   extra-cmake-modules,
   kdoctools,
@@ -14,7 +14,7 @@
   kwindowsystem,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "krusader";
   version = "2.8.1";
 
@@ -44,11 +44,11 @@ mkDerivation rec {
     kwindowsystem
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "http://www.krusader.org";
     description = "Norton/Total Commander clone for KDE";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ sander ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ sander ];
     mainProgram = "krusader";
   };
 }
