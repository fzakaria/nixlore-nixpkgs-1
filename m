From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] natural-docs: 2.3.1 -> 2.4 and build from source
Date: Fri, 11 Dec 2026 14:00:08 +0000
Message-ID: <600826.patch.d0142430f05e@nixpkgs.nixlore.dev>
In-Reply-To: <600826@nixpkgs.nixlore.dev>
References: <600826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600826/commits/d0142430f05e4d703c0ab4fd6718dc8a5d423437
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/natural-docs/package.nix | 53 +++++++++++++++---------
 1 file changed, 33 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/na/natural-docs/package.nix b/pkgs/by-name/na/natural-docs/package.nix
index e7a3741968cc..f5036c946378 100644
--- a/pkgs/by-name/na/natural-docs/package.nix
+++ b/pkgs/by-name/na/natural-docs/package.nix
@@ -1,31 +1,38 @@
 {
   stdenv,
-  fetchzip,
-  makeWrapper,
-  mono,
+  sqlite,
+  dotnetCorePackages,
+  buildDotnetModule,
+  fetchFromGitHub,
   lib,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+buildDotnetModule (finalAttrs: {
   pname = "natural-docs";
-  version = "2.3.1";
+  version = "2.4";
 
-  src = fetchzip {
-    url = "https://naturaldocs.org/download/natural_docs/${finalAttrs.version}/Natural_Docs_${finalAttrs.version}.zip";
-    sha256 = "sha256-gjAhS2hdFA8G+E5bJD18BQdb7PrBeRnpBBSlnVJ5hgY=";
+  src = fetchFromGitHub {
+    owner = "NaturalDocs";
+    repo = "NaturalDocs";
+    tag = "Version_${finalAttrs.version}";
+    hash = "sha256-x7+FKczAfKH6+cyZzR4FwdVP9s71ge0v3Kn60meCzJ4=";
   };
 
-  dontPatch = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -r . $out/
-    makeWrapper ${mono}/bin/mono $out/bin/NaturalDocs --add-flags "$out/NaturalDocs.exe"
-  '';
+  projectFile = "CLI/CLI.csproj";
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  runtimeDeps = [ sqlite ];
+  dotnetFlags = [
+    "-property:Platform=${
+      {
+        "aarch64-darwin" = "macOS_ARM64";
+        "aarch64-linux" = "Linux_ARM64";
+        "x86_64-darwin" = "macOS_x64";
+        "x86_64-linux" = "Linux_x64";
+      }
+      .${stdenv.hostPlatform.system}
+    }"
+  ];
 
   meta = {
     description = "Documentation generator for multiple programming languages";
@@ -41,6 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
       lib.maintainers.nkpvk
       lib.maintainers.Mop-u
     ];
-    mainProgram = "NaturalDocs";
+    mainProgram = "naturaldocs";
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
   };
 })
