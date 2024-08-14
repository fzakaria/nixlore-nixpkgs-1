From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mozillavpn: Use finalAttrs
Date: Wed, 14 Aug 2024 18:52:33 +0000
Message-ID: <334693.patch.dcf3cef2e701@nixpkgs.nixlore.dev>
In-Reply-To: <334693@nixpkgs.nixlore.dev>
References: <334693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334693/commits/dcf3cef2e70103c804ec87c120e32c06d50a1ef7
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit fa03a53979328cc9080b1b388f727d0897d942e1)
---
 pkgs/tools/networking/mozillavpn/default.nix | 36 ++++++++------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/pkgs/tools/networking/mozillavpn/default.nix b/pkgs/tools/networking/mozillavpn/default.nix
index cbc7755052f6..011af9aca20b 100644
--- a/pkgs/tools/networking/mozillavpn/default.nix
+++ b/pkgs/tools/networking/mozillavpn/default.nix
@@ -26,13 +26,13 @@
   wrapQtAppsHook,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "mozillavpn";
   version = "2.21.0";
   src = fetchFromGitHub {
     owner = "mozilla-mobile";
     repo = "mozilla-vpn-client";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
     hash = "sha256-XBvKSgMuWgMuV+is2G028UNQ4hID7tKiHFuMdPOZcsI=";
   };
@@ -40,7 +40,7 @@ let
 
   netfilterGoModules =
     (buildGoModule {
-      inherit
+      inherit (finalAttrs)
         pname
         version
         src
@@ -51,31 +51,23 @@ let
     }).goModules;
 
   extensionBridgeDeps = rustPlatform.fetchCargoTarball {
-    inherit src patches;
-    name = "${pname}-${version}-extension-bridge";
+    inherit (finalAttrs) src patches;
+    name = "${finalAttrs.pname}-${finalAttrs.version}-extension-bridge";
     preBuild = "cd extension/bridge";
     hash = "sha256-1BXlp9AC9oQo/UzCtgNWVv8Er2ERoDLKdlTYXLzodMQ=";
   };
   signatureDeps = rustPlatform.fetchCargoTarball {
-    inherit src patches;
-    name = "${pname}-${version}-signature";
+    inherit (finalAttrs) src patches;
+    name = "${finalAttrs.pname}-${finalAttrs.version}-signature";
     preBuild = "cd signature";
     hash = "sha256-GtkDkeFdPsLuTpZh5UqIhFMpzW3HMkbz7npryOQkkGw=";
   };
   qtgleanDeps = rustPlatform.fetchCargoTarball {
-    inherit src patches;
-    name = "${pname}-${version}-qtglean";
+    inherit (finalAttrs) src patches;
+    name = "${finalAttrs.pname}-${finalAttrs.version}-qtglean";
     preBuild = "cd qtglean";
     hash = "sha256-HFmRcfxCcc83IPPIovbf3jNftp0olKQ6RzV8vPpCYAM=";
   };
-in
-stdenv.mkDerivation {
-  inherit
-    pname
-    version
-    src
-    patches
-    ;
 
   buildInputs = [
     libcap
@@ -106,17 +98,17 @@ stdenv.mkDerivation {
 
   postUnpack = ''
     pushd source/extension/bridge
-    cargoDeps='${extensionBridgeDeps}' cargoSetupPostUnpackHook
+    cargoDeps='${finalAttrs.extensionBridgeDeps}' cargoSetupPostUnpackHook
     extensionBridgeDepsCopy="$cargoDepsCopy"
     popd
 
     pushd source/signature
-    cargoDeps='${signatureDeps}' cargoSetupPostUnpackHook
+    cargoDeps='${finalAttrs.signatureDeps}' cargoSetupPostUnpackHook
     signatureDepsCopy="$cargoDepsCopy"
     popd
 
     pushd source/qtglean
-    cargoDeps='${qtgleanDeps}' cargoSetupPostUnpackHook
+    cargoDeps='${finalAttrs.qtgleanDeps}' cargoSetupPostUnpackHook
     qtgleanDepsCopy="$cargoDepsCopy"
     popd
   '';
@@ -131,7 +123,7 @@ stdenv.mkDerivation {
     substituteInPlace extension/CMakeLists.txt \
       --replace '/etc' "$out/etc"
 
-    ln -s '${netfilterGoModules}' linux/netfilter/vendor
+    ln -s '${finalAttrs.netfilterGoModules}' linux/netfilter/vendor
 
     pushd extension/bridge
     cargoDepsCopy="$extensionBridgeDepsCopy" cargoSetupPostPatchHook
@@ -170,4 +162,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ andersk ];
     platforms = lib.platforms.linux;
   };
-}
+})
