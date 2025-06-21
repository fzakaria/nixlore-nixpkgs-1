From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jugglinglab: add flag to install example patterns
Date: Sat, 21 Jun 2025 11:09:51 +0000
Message-ID: <418704.patch.d5db53ae17a2@nixpkgs.nixlore.dev>
In-Reply-To: <418704@nixpkgs.nixlore.dev>
References: <418704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418704/commits/d5db53ae17a2c3807b99d013d566f6f1700e57e6
X-GitHub-Login: afix-space
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jugglinglab/package.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ju/jugglinglab/package.nix b/pkgs/by-name/ju/jugglinglab/package.nix
index 77130b1dc5d4..adce2f7c95f2 100644
--- a/pkgs/by-name/ju/jugglinglab/package.nix
+++ b/pkgs/by-name/ju/jugglinglab/package.nix
@@ -3,11 +3,19 @@
   stdenv,
   maven,
   fetchFromGitHub,
+  fetchzip,
   makeWrapper,
   wrapGAppsHook3,
   jre,
+  # install example Juggling Lab pattern files
+  withPatterns ? false,
+  # automatically set the working directory to the directory
+  # containing the pattern files for easier access
+  withPatternsWorkdir ? withPatterns,
 }:
 
+assert withPatternsWorkdir -> withPatterns;
+
 let
   platformName =
     {
@@ -50,6 +58,16 @@ maven.buildMavenPackage rec {
 
   dontWrapGApps = true;
 
+  patterns =
+    if withPatterns then
+      fetchzip {
+        # URL found on https://jugglinglab.org/
+        url = "https://storage.googleapis.com/jugglinglab-dl/Patterns-220114.zip";
+        hash = "sha256-J9lRNEHWBzZLONOnmonXR1+2Wvk7zNclU6NrDMnHkRE=";
+      }
+    else
+      null;
+
   installPhase = ''
     runHook preInstall
 
@@ -57,6 +75,9 @@ maven.buildMavenPackage rec {
     ${lib.optionalString (platformName != null) ''
       install -Dm755 bin/ortools-lib/ortools-${platformName}/* -t $out/lib/ortools-lib
     ''}
+    ${lib.optionalString withPatterns ''
+      cp -a $patterns $out/share/jugglinglab/patterns;
+    ''}
 
     runHook postInstall
   '';
@@ -66,7 +87,8 @@ maven.buildMavenPackage rec {
     makeWrapper ${jre}/bin/java $out/bin/jugglinglab \
         "''${gappsWrapperArgs[@]}" \
         --add-flags "-Xss2048k -Djava.library.path=$out/lib/ortools-lib" \
-        --add-flags "-jar $out/share/jugglinglab/JugglingLab.jar"
+        --add-flags "-jar $out/share/jugglinglab/JugglingLab.jar" \
+        ${lib.optionalString withPatternsWorkdir "--set-default JL_WORKING_DIR $out/share/jugglinglab/patterns"}
 
     makeWrapper $out/bin/jugglinglab $out/bin/jlab \
         --set-default JL_IS_CLI 1
