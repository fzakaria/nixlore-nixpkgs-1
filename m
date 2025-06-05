From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zbctl: 8.2.11 -> 8.4.19
Date: Thu, 05 Jun 2025 01:36:36 +0000
Message-ID: <414108.patch.418b4e0ab1cc@nixpkgs.nixlore.dev>
In-Reply-To: <414108@nixpkgs.nixlore.dev>
References: <414108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414108/commits/418b4e0ab1ccbc7b132b8b186c8361b356fbeb18
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zb/zbctl/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/zb/zbctl/package.nix b/pkgs/by-name/zb/zbctl/package.nix
index 4e04d7b42474..4b6a5c6d3a6f 100644
--- a/pkgs/by-name/zb/zbctl/package.nix
+++ b/pkgs/by-name/zb/zbctl/package.nix
@@ -4,20 +4,20 @@
   fetchurl,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zbctl";
-  version = "8.2.11";
+  version = "8.4.19";
 
   src =
     if stdenvNoCC.hostPlatform.system == "x86_64-darwin" then
       fetchurl {
-        url = "https://github.com/camunda/zeebe/releases/download/${version}/zbctl.darwin";
-        sha256 = "0390n6wmlmfwqf6fvw6wqg6hbrs7bm9x2cdaajlw87377lklypkf";
+        url = "https://github.com/camunda/zeebe/releases/download/${finalAttrs.version}/zbctl.darwin";
+        hash = "sha256-RuZX9TWuXBxxegLw0La0l9/6zh96V/2trJvZUoCvTKk=";
       }
     else if stdenvNoCC.hostPlatform.system == "x86_64-linux" then
       fetchurl {
-        url = "https://github.com/camunda/zeebe/releases/download/${version}/zbctl";
-        sha256 = "081hc0nynwg014lhsxxyin4rc2i9z6wh8q9i98cjjd8kgr41h096";
+        url = "https://github.com/camunda/zeebe/releases/download/${finalAttrs.version}/zbctl";
+        hash = "sha256-NTJqmcOzpOzHjrtOHBU2J3u0f7sESBeZMbb8kx3zR38=";
       }
     else
       throw "Unsupported platform ${stdenvNoCC.hostPlatform.system}";
@@ -28,9 +28,9 @@ stdenvNoCC.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin
-    cp $src $out/bin/zbctl
-    chmod +x $out/bin/zbctl
+
+    install -Dm755 $src $out/bin/zbctl
+
     runHook postInstall
   '';
 
@@ -38,7 +38,7 @@ stdenvNoCC.mkDerivation rec {
     description = "Command line interface to interact with Camunda 8 and Zeebe";
     homepage = "https://docs.camunda.io/docs/apis-clients/cli-client/";
     downloadPage = "https://github.com/camunda/zeebe/releases";
-    changelog = "https://github.com/camunda/zeebe/releases/tag/${version}";
+    changelog = "https://github.com/camunda/zeebe/releases/tag/${finalAttrs.version}";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.asl20;
     platforms = [
@@ -57,4 +57,4 @@ stdenvNoCC.mkDerivation rec {
     '';
     mainProgram = "zbctl";
   };
-}
+})
