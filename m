From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] triforce-lv2: remove `with lib`
Date: Wed, 25 Jun 2025 16:42:12 +0000
Message-ID: <419960.patch.93ca49e6457d@nixpkgs.nixlore.dev>
In-Reply-To: <419960@nixpkgs.nixlore.dev>
References: <419960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419960/commits/93ca49e6457df215cbec42825d76c1327008e051
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also make `meta.maintainers` a bit more diff-friendly.
---
 pkgs/by-name/tr/triforce-lv2/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/triforce-lv2/package.nix b/pkgs/by-name/tr/triforce-lv2/package.nix
index 6463ba965b80..272a5c5aa6c3 100644
--- a/pkgs/by-name/tr/triforce-lv2/package.nix
+++ b/pkgs/by-name/tr/triforce-lv2/package.nix
@@ -32,11 +32,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       runHook postInstall
     '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/chadmed/triforce";
     description = "Minimum Variance Distortionless Response adaptive beamformer for the microphone array found in some Apple Silicon laptops";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ yuka ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      yuka
+    ];
+    platforms = lib.platforms.linux;
   };
 })
