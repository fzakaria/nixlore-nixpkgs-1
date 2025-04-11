From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opengist: use finalAttrs pattern
Date: Fri, 11 Apr 2025 15:25:29 +0000
Message-ID: <397960.patch.d344ca55871f@nixpkgs.nixlore.dev>
In-Reply-To: <397960@nixpkgs.nixlore.dev>
References: <397960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397960/commits/d344ca55871f89e31beed11f4b1d737cc47d45f9
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opengist/package.nix | 34 ++++++++++++++++------------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
index 3d3b5c2477b0..b46073964718 100644
--- a/pkgs/by-name/op/opengist/package.nix
+++ b/pkgs/by-name/op/opengist/package.nix
@@ -9,23 +9,26 @@
   git,
   writableTmpDirAsHomeHook,
 }:
-let
-  # finalAttrs when 🥺 (buildGoModule does not support them)
-  # https://github.com/NixOS/nixpkgs/issues/273815
+
+buildGoModule (finalAttrs: {
+  pname = "opengist";
+
   version = "1.9.1";
+
   src = fetchFromGitHub {
     owner = "thomiceli";
     repo = "opengist";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Zjn38OGnDtgD2OfIhgUxWo0Cx+ZmNv6UjJanASbjiYU=";
   };
 
   frontend = buildNpmPackage {
     pname = "opengist-frontend";
-    inherit version src;
+    inherit (finalAttrs) version src;
+
     # npm complains of "invalid package". shrug. we can give it a version.
     postPatch = ''
-      ${lib.getExe jq} '.version = "${version}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
+      ${lib.getExe jq} '.version = "${finalAttrs.version}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
     '';
 
     # copy pasta from the Makefile upstream, seems to be a workaround of sass
@@ -42,15 +45,14 @@ let
 
     npmDepsHash = "sha256-Uh+oXd//G/lPAMXRxijjEOpQNmeXK/XCIU7DJN3ujaY=";
   };
-in
-buildGoModule {
-  pname = "opengist";
-  inherit version src;
+
   vendorHash = "sha256-aqfr3yGyTXDtZDU8d1lbWWvFfY4fo6/PsSDwpiDtM90=";
+
   tags = [ "fs_embed" ];
+
   ldflags = [
     "-s"
-    "-X github.com/thomiceli/opengist/internal/config.OpengistVersion=v${version}"
+    "-X github.com/thomiceli/opengist/internal/config.OpengistVersion=v${finalAttrs.version}"
   ];
 
   nativeCheckInputs = [
@@ -62,16 +64,18 @@ buildGoModule {
 
   checkPhase = ''
     runHook preCheck
+
     make test
+
     runHook postCheck
   '';
 
   postPatch = ''
-    cp -R ${frontend}/public/{manifest.json,assets} public/
+    cp -R ${finalAttrs.frontend}/public/{manifest.json,assets} public/
   '';
 
   passthru = {
-    inherit frontend;
+    inherit (finalAttrs) frontend;
     updateScript = ./update.sh;
   };
 
@@ -79,9 +83,9 @@ buildGoModule {
     description = "Self-hosted pastebin powered by Git";
     homepage = "https://github.com/thomiceli/opengist";
     license = lib.licenses.agpl3Only;
-    changelog = "https://github.com/thomiceli/opengist/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/thomiceli/opengist/blob/v${finalAttrs.version}/CHANGELOG.md";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ phanirithvij ];
     mainProgram = "opengist";
   };
-}
+})
