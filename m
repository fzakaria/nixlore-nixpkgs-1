From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] chromaprint: make building tools and examples optional
Date: Thu, 27 Feb 2025 22:05:14 +0000
Message-ID: <385652.patch.11ce07956ee8@nixpkgs.nixlore.dev>
In-Reply-To: <385652@nixpkgs.nixlore.dev>
References: <385652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385652/commits/11ce07956ee8cfbc28a09657f84c9aa331213827
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromaprint/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
index 7240a065ee7d..88bdec77a49b 100644
--- a/pkgs/by-name/ch/chromaprint/package.nix
+++ b/pkgs/by-name/ch/chromaprint/package.nix
@@ -9,6 +9,8 @@
   ffmpeg-headless,
   darwin,
   zlib,
+  withExamples ? true,
+  withTools ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,15 +63,18 @@ stdenv.mkDerivation (finalAttrs: {
     );
 
   cmakeFlags = [
-    "-DBUILD_EXAMPLES=ON"
-    "-DBUILD_TOOLS=ON"
+    (lib.cmakeBool "BUILD_EXAMPLES" withExamples)
+    (lib.cmakeBool "BUILD_TOOLS" withTools)
   ];
 
-  meta = {
-    homepage = "https://acoustid.org/chromaprint";
-    description = "AcoustID audio fingerprinting library";
-    mainProgram = "fpcalc";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.unix;
-  };
+  meta =
+    {
+      homepage = "https://acoustid.org/chromaprint";
+      description = "AcoustID audio fingerprinting library";
+      license = lib.licenses.lgpl21Plus;
+      platforms = lib.platforms.unix;
+    }
+    // lib.attrsets.optionalAttrs withTools {
+      mainProgram = "fpcalc";
+    };
 })
