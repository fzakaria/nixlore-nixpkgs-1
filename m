From: "Adolfo Santiago" <epoch@adol.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio: 2024.2.1.9 -> 2024.2.1.11
Date: Sat, 16 Nov 2024 12:35:55 +0000
Message-ID: <356454.patch.ba873114fcc3@nixpkgs.nixlore.dev>
In-Reply-To: <356454@nixpkgs.nixlore.dev>
References: <356454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356454/commits/ba873114fcc3dd676d0d5646ab3dc1658c61037a
X-GitHub-Login: captainepoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/android-studio/default.nix             | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 2b9ad0ba96b8..bdfa78ac8a31 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -1,19 +1,19 @@
 { callPackage, makeFontsConf, buildFHSEnv, tiling_wm ? false }:
 
 let
-  mkStudio = opts: callPackage (import ./common.nix opts) {
-    fontsConf = makeFontsConf {
-      fontDirectories = [];
+  mkStudio = opts:
+    callPackage (import ./common.nix opts) {
+      fontsConf = makeFontsConf { fontDirectories = [ ]; };
+      inherit buildFHSEnv;
+      inherit tiling_wm;
     };
-    inherit buildFHSEnv;
-    inherit tiling_wm;
-  };
   stableVersion = {
     version = "2024.2.1.12"; # "Android Studio Ladybug | 2024.2.1 Patch 3"
     sha256Hash = "sha256-TfUax9c+RSAzg0GKU3yVYsWL72q4DUB0zZiss4flyqY=";
   };
   betaVersion = {
-    version = "2024.2.2.12"; # "Android Studio Ladybug Feature Drop | 2024.2.2 RC 2"
+    version =
+      "2024.2.2.12"; # "Android Studio Ladybug Feature Drop | 2024.2.2 RC 2"
     sha256Hash = "sha256-zfiTjyD2bMIJ+GVQyg7qUT7306roqYsdRkPECZ/Rdnc=";
   };
   latestVersion = {
