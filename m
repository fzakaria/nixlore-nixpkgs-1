From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] clash-verge-rev: 1.6.6 -> 1.7.2
Date: Wed, 03 Jul 2024 06:44:14 +0000
Message-ID: <324244.patch.fb067171b249@nixpkgs.nixlore.dev>
In-Reply-To: <324244@nixpkgs.nixlore.dev>
References: <324244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324244/commits/fb067171b249c3b80fec8098e94e5a69966faf6a
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/clash-verge-rev/clash-verge-rev/compare/v1.6.6...v1.7.2
---
 pkgs/by-name/cl/clash-verge-rev/package.nix | 67 ++++++++++++++++++---
 1 file changed, 57 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 03a42f586f6c..2542e77f7d4b 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -1,19 +1,66 @@
-{ lib
-, clash-verge
-, fetchurl
+{
+  lib,
+  autoPatchelfHook,
+  clash-meta,
+  dpkg,
+  fetchurl,
+  libayatana-appindicator,
+  nix-update-script,
+  openssl,
+  stdenv,
+  udev,
+  webkitgtk,
+  wrapGAppsHook3,
 }:
 
-clash-verge.overrideAttrs (old: rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "clash-verge-rev";
-  version = "1.6.6";
+  version = "1.7.2";
 
   src = fetchurl {
-    url = "https://github.com/clash-verge-rev/clash-verge-rev/releases/download/v${version}/clash-verge_${version}_amd64.deb";
-    hash = "sha256-x+Xkasg6Yzft5CLg2YFCRkgpDeiVvvdmcLjrg+oIOT8=";
+    url = "https://github.com/clash-verge-rev/clash-verge-rev/releases/download/v${finalAttrs.version}/clash-verge_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-AYWX2kfknhKZ7gmi50mu9VM3kz+Rufwpyt2QTyD4wUo=";
   };
 
-  meta = old.meta // (with lib; {
+  nativeBuildInputs = [
+    dpkg
+    wrapGAppsHook3
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    openssl
+    webkitgtk
+  ];
+
+  runtimeDependencies = [
+    (lib.getLib udev)
+    libayatana-appindicator
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mv usr/* $out
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    rm -f $out/bin/verge-mihomo
+    ln -sf ${lib.getExe clash-meta} $out/bin/verge-mihomo
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Clash GUI based on tauri";
     homepage = "https://github.com/clash-verge-rev/clash-verge-rev";
-    maintainers = with maintainers; [ Guanran928 ];
-  });
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "clash-verge";
+    maintainers = with lib.maintainers; [ Guanran928 ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
 })
