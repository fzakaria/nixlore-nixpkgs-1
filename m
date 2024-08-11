From: "Joseph Stahl" <1269177+josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] recyclarr: use finalAttrs for buildDotnetModule
Date: Sun, 11 Aug 2024 23:10:48 +0000
Message-ID: <334009.patch.aaba7b83709e@nixpkgs.nixlore.dev>
In-Reply-To: <334009@nixpkgs.nixlore.dev>
References: <334009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334009/commits/aaba7b83709eacf862cf36449d9d33428fed505b
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recyclarr/package.nix | 31 +++++++++++----------------
 1 file changed, 13 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
index 86108f1c80a5..1ec4192bdd9c 100644
--- a/pkgs/by-name/re/recyclarr/package.nix
+++ b/pkgs/by-name/re/recyclarr/package.nix
@@ -6,7 +6,6 @@
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
-  recyclarr,
   testers,
 }:
 let
@@ -18,14 +17,14 @@ let
     </configuration>
   '';
 in
-buildDotnetModule rec {
+buildDotnetModule (finalAttrs: {
   pname = "recyclarr";
   version = "7.2.1";
 
   src = fetchFromGitHub {
     owner = "recyclarr";
-    repo = pname;
-    rev = "v${version}";
+    repo = "recyclarr";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-KXFGT1fprRKN+V+3k0hpjjaI/xpw6UDAk+jj9zMek7k=";
   };
 
@@ -34,10 +33,10 @@ buildDotnetModule rec {
 
   prePatch = ''
     substituteInPlace src/Recyclarr.Cli/Program.cs \
-      --replace-fail '$"v{GitVersionInformation.SemVer} ({GitVersionInformation.FullBuildMetaData})"' '"${version}-nixpkgs"'
+      --replace-fail '$"v{GitVersionInformation.SemVer} ({GitVersionInformation.FullBuildMetaData})"' '"${finalAttrs.version}-nixpkgs"'
 
     substituteInPlace src/Recyclarr.Cli/Console/Setup/ProgramInformationDisplayTask.cs \
-      --replace-fail 'GitVersionInformation.InformationalVersion' '"${version}-nixpkgs"'
+      --replace-fail 'GitVersionInformation.InformationalVersion' '"${finalAttrs.version}-nixpkgs"'
   '';
   patches = [ ./001-Git-Version.patch ];
 
@@ -61,23 +60,19 @@ buildDotnetModule rec {
 
   passthru = {
     updateScript = ./update.sh;
-    tests.version = testers.testVersion { package = recyclarr; };
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Automatically sync TRaSH guides to your Sonarr and Radarr instances";
     homepage = "https://recyclarr.dev/";
-    changelog = "https://github.com/recyclarr/recyclarr/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/recyclarr/recyclarr/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       josephst
       aldoborrero
     ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
+    mainProgram = "recyclarr";
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
   };
-}
+})
