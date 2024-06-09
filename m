From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] clash-nyanpasu: don't override other package
Date: Sun, 09 Jun 2024 13:35:48 +0000
Message-ID: <318525.patch.1055046ddd3b@nixpkgs.nixlore.dev>
In-Reply-To: <318525@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525/commits/1055046ddd3b9aed51fda477bac586994184d874
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-nyanpasu/package.nix | 65 ++++++++++++++++++----
 1 file changed, 53 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/cl/clash-nyanpasu/package.nix b/pkgs/by-name/cl/clash-nyanpasu/package.nix
index 90da8892b094..159337a9c982 100644
--- a/pkgs/by-name/cl/clash-nyanpasu/package.nix
+++ b/pkgs/by-name/cl/clash-nyanpasu/package.nix
@@ -1,12 +1,18 @@
-{ lib
-, clash-verge
-, mihomo
-, fetchurl
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  wrapGAppsHook3,
+  autoPatchelfHook,
+  clash-meta,
+  openssl,
+  webkitgtk,
+  udev,
+  libayatana-appindicator,
 }:
 
-(clash-verge.override {
-  clash-meta = mihomo;
-}).overrideAttrs (old: rec {
+stdenv.mkDerivation rec {
   pname = "clash-nyanpasu";
   version = "1.4.5";
 
@@ -15,9 +21,44 @@
     hash = "sha256-cxaq7Rndf0ytEaqc7CGQix5SOAdsTOoTj1Jlhjr5wEA=";
   };
 
-  meta = old.meta // (with lib; {
-    homepage = "https://github.com/keiko233/clash-nyanpasu";
-    maintainers = with maintainers; [ Guanran928 ];
+  nativeBuildInputs = [
+    dpkg
+    wrapGAppsHook3
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    openssl
+    webkitgtk
+    stdenv.cc.cc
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
+    rm -f $out/bin/clash
+    ln -sf ${lib.getExe clash-meta} $out/bin/${clash-meta.meta.mainProgram}
+  '';
+
+  meta = with lib; {
+    description = "Clash GUI based on tauri";
+    homepage = "https://github.com/LibNyanpasu/clash-nyanpasu";
+    license = licenses.gpl3Plus;
     mainProgram = "clash-nyanpasu";
-  });
-})
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ Guanran928 ];
+  };
+}
