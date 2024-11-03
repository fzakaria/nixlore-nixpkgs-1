From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gcs: use npmConfigHook and finalAttrs
Date: Sun, 03 Nov 2024 22:48:00 +0000
Message-ID: <353526.patch.9273a7414514@nixpkgs.nixlore.dev>
In-Reply-To: <353526@nixpkgs.nixlore.dev>
References: <353526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353526/commits/9273a741451445a07834a4f2010f1040de0aaeef
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcs/package.nix | 56 ++++++++++++++++++---------------
 1 file changed, 30 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index e6c5ee6c5486..df99a19218c7 100644
--- a/pkgs/by-name/gc/gcs/package.nix
+++ b/pkgs/by-name/gc/gcs/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
   stdenv,
-  buildGoModule,
-  buildNpmPackage,
+  buildGoModule2,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
   fetchFromGitHub,
   cacert,
   unzip,
@@ -20,14 +22,14 @@
   apple-sdk_11,
 }:
 
-buildGoModule rec {
+buildGoModule2 (finalAttrs: {
   pname = "gcs";
   version = "5.28.1";
 
   src = fetchFromGitHub {
     owner = "richardwilkes";
     repo = "gcs";
-    rev = "refs/tags/v${version}";
+    rev = "refs/tags/v${finalAttrs.version}";
 
     nativeBuildInputs = [
       cacert
@@ -46,34 +48,36 @@ buildGoModule rec {
     hash = "sha256-ArJ+GveG2Y1PYeCuIFJoQ3eVyqvAi4HEeAEd4X03yu4=";
   };
 
-  modPostBuild = ''
-    chmod +w vendor/github.com/richardwilkes/pdf
-    sed -i 's|-lmupdf[^ ]* |-lmupdf |g' vendor/github.com/richardwilkes/pdf/pdf.go
-  '';
+  overrideModAttrs = {
+    postBuild = ''
+      chmod +w vendor/github.com/richardwilkes/pdf
+      sed -i 's|-lmupdf[^ ]* |-lmupdf |g' vendor/github.com/richardwilkes/pdf/pdf.go
+    '';
+  };
 
   vendorHash = "sha256-EmAGkQ+GHzVbSq/nPu0awL79jRmZuMHheBWwanfEgGI=";
 
-  frontend = buildNpmPackage {
-    name = "${pname}-${version}-frontend";
+  nativeBuildInputs = [
+    pkg-config
+    npmHooks.npmConfigHook
+    nodejs
+  ];
 
-    inherit src;
-    sourceRoot = "${src.name}/server/frontend";
-    npmDepsHash = "sha256-LqOH3jhp4Mx7JGYSjF29kVUny3xNn7oX0qCYi79SH4w=";
+  npmRoot = "server/frontend";
 
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out
-      cp -r dist $out/dist
-      runHook postInstall
-    '';
+  npmDeps = fetchNpmDeps {
+    name = "gcs-${finalAttrs.version}-frontend-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
+    hash = "sha256-LqOH3jhp4Mx7JGYSjF29kVUny3xNn7oX0qCYi79SH4w=";
   };
 
-  postPatch = ''
-    cp -r ${frontend}/dist server/frontend/dist
+  preBuild = ''
+    pushd "$npmRoot"
+    npm run build
+    popd
   '';
 
-  nativeBuildInputs = [ pkg-config ];
-
   buildInputs =
     [
       mupdf
@@ -98,7 +102,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/richardwilkes/toolbox/cmdline.AppVersion=${version}"
+    "-X github.com/richardwilkes/toolbox/cmdline.AppVersion=${finalAttrs.version}"
   ];
 
   installPhase = ''
@@ -108,7 +112,7 @@ buildGoModule rec {
   '';
 
   meta = {
-    changelog = "https://github.com/richardwilkes/gcs/releases/tag/v${version}";
+    changelog = "https://github.com/richardwilkes/gcs/releases/tag/v${finalAttrs.version}";
     description = "Stand-alone, interactive, character sheet editor for the GURPS 4th Edition roleplaying game system";
     homepage = "https://gurpscharactersheet.com/";
     license = lib.licenses.mpl20;
@@ -118,4 +122,4 @@ buildGoModule rec {
     # incompatible vendor/github.com/richardwilkes/unison/internal/skia/libskia_linux.a
     broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
   };
-}
+})
