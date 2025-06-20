From: "Fang Deng" <fang@elfang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] rime-wanxiang: make data updater optional
Date: Fri, 20 Jun 2025 02:28:47 +0000
Message-ID: <418310.patch.9c6303976f65@nixpkgs.nixlore.dev>
In-Reply-To: <418310@nixpkgs.nixlore.dev>
References: <418310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418310/commits/9c6303976f65dc0c2d6806586ab8a4ebe5820a3b
X-GitHub-Login: peromage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-wanxiang/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
index 9746666b66fa..0d4b464f9e64 100644
--- a/pkgs/by-name/ri/rime-wanxiang/package.nix
+++ b/pkgs/by-name/ri/rime-wanxiang/package.nix
@@ -5,8 +5,14 @@
   librime,
   rime-data,
   nix-update-script,
+  callPackage,
+  useDataUpdater ? false,
 }:
 
+let
+  dataUpdater = callPackage ./data-updater.nix {};
+
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rime-wanxiang";
   version = "8.1.4";
@@ -23,6 +29,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     rime-data
   ];
 
+  buildInputs = lib.optional useDataUpdater dataUpdater;
+
   dontConfigure = true;
 
   postPatch = ''
@@ -54,6 +62,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postInstall = lib.optionalString useDataUpdater ''
+    bin=$out/bin
+    mkdir -p $bin
+    ln -s ${dataUpdater}/bin/* $bin
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
