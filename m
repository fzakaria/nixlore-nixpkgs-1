From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sc2-headless: Only check license on drvPath/outPath
Date: Fri, 22 Dec 2023 19:44:43 +0000
Message-ID: <276120.patch.64b6271c7b40@nixpkgs.nixlore.dev>
In-Reply-To: <276120@nixpkgs.nixlore.dev>
References: <276120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276120/commits/64b6271c7b406c097e3815f94672aa72f31f504d
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the top-level attribute itself evaluate, allowing querying of metadata and
co.
---
 .../machine-learning/sc2-headless/default.nix | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/science/machine-learning/sc2-headless/default.nix b/pkgs/applications/science/machine-learning/sc2-headless/default.nix
index d96d71695e75..625dd7b8185a 100644
--- a/pkgs/applications/science/machine-learning/sc2-headless/default.nix
+++ b/pkgs/applications/science/machine-learning/sc2-headless/default.nix
@@ -6,14 +6,18 @@
 , licenseAccepted ? config.sc2-headless.accept_license or false
 }:
 
-if !licenseAccepted then throw ''
-    You must accept the Blizzard® Starcraft® II AI and Machine Learning License at
-    https://blzdistsc2-a.akamaihd.net/AI_AND_MACHINE_LEARNING_LICENSE.html
-    by setting nixpkgs config option 'sc2-headless.accept_license = true;'
-  ''
-else assert licenseAccepted;
 let maps = callPackage ./maps.nix {};
-in stdenv.mkDerivation rec {
+in
+# This will check the license only when evaluating drvPath or outPath
+lib.extendDerivation (
+  if !licenseAccepted then throw ''
+      You must accept the Blizzard® Starcraft® II AI and Machine Learning License at
+      https://blzdistsc2-a.akamaihd.net/AI_AND_MACHINE_LEARNING_LICENSE.html
+      by setting nixpkgs config option 'sc2-headless.accept_license = true;'
+    ''
+  else true
+) {}
+(stdenv.mkDerivation rec {
   version = "4.7.1";
   pname = "sc2-headless";
 
@@ -59,4 +63,4 @@ in stdenv.mkDerivation rec {
     };
     maintainers = with lib.maintainers; [ ];
   };
-}
+})
