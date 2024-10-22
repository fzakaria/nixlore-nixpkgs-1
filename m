From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cantor: fix build
Date: Tue, 22 Oct 2024 12:01:19 +0000
Message-ID: <350470.patch.a8d211376f8e@nixpkgs.nixlore.dev>
In-Reply-To: <350470@nixpkgs.nixlore.dev>
References: <350470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350470/commits/a8d211376f8e50202cf608751fa59f2c47565d1f
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/cantor.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/kde/cantor.nix b/pkgs/applications/kde/cantor.nix
index d98b4e8d6181..6af2b207ed41 100644
--- a/pkgs/applications/kde/cantor.nix
+++ b/pkgs/applications/kde/cantor.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   shared-mime-info,
 
+  fetchpatch,
   qtbase,
   qtsvg,
   qttools,
@@ -107,16 +108,24 @@ mkDerivation {
   # Causes failures on Hydra and ofborg from some reason
   enableParallelBuilding = false;
 
-  meta = with lib; {
+  patches = [
+    # fix build for julia 1.1 from upstream
+    (fetchpatch {
+      url = "https://github.com/KDE/cantor/commit/ed9525ec7895c2251668d11218f16f186db48a59.patch?full_index=1";
+      hash = "sha256-paq0e7Tl2aiUjBf1bDHLLUpShwdCQLICNTPNsXSoe5M=";
+    })
+  ];
+
+  meta = {
     description = "Front end to powerful mathematics and statistics packages";
     homepage = "https://cantor.kde.org/";
-    license = with licenses; [
+    license = with lib.licenses; [
       bsd3
       cc0
       gpl2Only
       gpl2Plus
       gpl3Only
     ];
-    maintainers = with maintainers; [ hqurve ];
+    maintainers = with lib.maintainers; [ hqurve ];
   };
 }
