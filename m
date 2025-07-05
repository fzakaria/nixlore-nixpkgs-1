From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hiddify-app: refactor
Date: Sat, 05 Jul 2025 01:35:26 +0000
Message-ID: <422577.patch.85e6463c7d5c@nixpkgs.nixlore.dev>
In-Reply-To: <422577@nixpkgs.nixlore.dev>
References: <422577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422577/commits/85e6463c7d5c979cfb23e031c1e96bf2534f7f5e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiddify-app/package.nix | 40 ++++++++++++-------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
index 5c6c10660455..733a709cb3eb 100644
--- a/pkgs/by-name/hi/hiddify-app/package.nix
+++ b/pkgs/by-name/hi/hiddify-app/package.nix
@@ -1,17 +1,17 @@
 {
   lib,
-  fetchFromGitHub,
-  flutter324,
   buildGoModule,
-  libayatana-appindicator,
-  makeDesktopItem,
+  flutter324,
+  fetchFromGitHub,
   copyDesktopItems,
   autoPatchelfHook,
+  makeDesktopItem,
+  libayatana-appindicator,
 }:
 
 let
   metaCommon = {
-    description = "Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc";
+    description = "Proxy client based on Sing-box universal proxy tool-chain";
     license = with lib.licenses; [
       unfree # upstream adds non-free additional conditions. https://github.com/hiddify/hiddify-app/blob/0f6b15057f626016fcd7a0c075f1c8c2f606110a/LICENSE.md#additional-conditions-to-gpl-v3
       gpl3Only
@@ -19,25 +19,25 @@ let
     maintainers = with lib.maintainers; [ ];
   };
 
-  libcore = buildGoModule rec {
+  GO_BUILD_FLAGS = ''
+    -tags "with_gvisor,with_quic,with_wireguard,with_ech,with_utls,with_clash_api,with_grpc" \
+    -trimpath \
+    -ldflags "-s -w" \
+  '';
+
+  libcore = buildGoModule (finalAttrs: {
     pname = "hiddify-core";
     version = "3.1.8";
 
     src = fetchFromGitHub {
       owner = "hiddify";
       repo = "hiddify-core";
-      tag = "v${version}";
+      tag = "v${finalAttrs.version}";
       hash = "sha256-NRzzkC3xbRVP20Pm29bHf8YpxmnjISgF46c8l9qU4rA=";
     };
 
     vendorHash = "sha256-a7NFZt4/w2+oaZG3ncaOrrhASxUptcWS/TeaIQrgLe4=";
 
-    GO_BUILD_FLAGS = ''
-      -tags "with_gvisor,with_quic,with_wireguard,with_ech,with_utls,with_clash_api,with_grpc" \
-      -trimpath \
-      -ldflags "-s -w" \
-    '';
-
     buildPhase = ''
       runHook preBuild
 
@@ -53,7 +53,7 @@ let
       runHook preInstall
 
       install -Dm0755 bin/HiddifyCli $out/bin/HiddifyCli
-      install -Dm0755 lib/libcore.so $out/lib/libcore.so
+      install -Dm0644 lib/libcore.so $out/lib/libcore.so
 
       runHook postInstall
     '';
@@ -62,9 +62,9 @@ let
       homepage = "https://github.com/hiddify/hiddify-core";
       mainProgram = "HiddifyCli";
     };
-  };
+  });
 in
-flutter324.buildFlutterApplication {
+flutter324.buildFlutterApplication rec {
   pname = "hiddify-app";
   version = "2.5.7-unstable-2025-01-06";
 
@@ -85,7 +85,7 @@ flutter324.buildFlutterApplication {
 
   postPatch = ''
     substituteInPlace linux/my_application.cc \
-      --replace-fail "./hiddify.png" "${placeholder "out"}/share/pixmaps/hiddify.png"
+      --replace-fail "./hiddify.png" "$out/share/pixmaps/hiddify.png"
   '';
 
   nativeBuildInputs = [
@@ -137,15 +137,15 @@ flutter324.buildFlutterApplication {
   '';
 
   preFixup = ''
-    patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" $out/app/hiddify-app/lib/lib*.so
+    patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" $out/app/${pname}/lib/lib*.so
   '';
 
   extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : $out/app/hiddify-app/lib
+    --prefix LD_LIBRARY_PATH : $out/app/${pname}/lib
   '';
 
   meta = metaCommon // {
-    homepage = "https://hiddify.com";
+    homepage = "https://github.com/hiddify/hiddify-app";
     mainProgram = "hiddify";
     platforms = lib.platforms.linux;
   };
