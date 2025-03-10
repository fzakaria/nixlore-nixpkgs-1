From: "Winston R. Milling" <Winston@Milli.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legcord: add `autoPatchElfHook` for venmic module
Date: Mon, 10 Mar 2025 21:56:11 +0000
Message-ID: <388827.patch.319bcbb8ce56@nixpkgs.nixlore.dev>
In-Reply-To: <388827@nixpkgs.nixlore.dev>
References: <388827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388827/commits/319bcbb8ce56c4de01b686546fbe9f5118c2092a
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/legcord/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
index dc5f54495fdd..b8a3109d85a6 100644
--- a/pkgs/by-name/le/legcord/package.nix
+++ b/pkgs/by-name/le/legcord/package.nix
@@ -8,6 +8,9 @@
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
+  autoPatchelfHook,
+  pipewire,
+  libpulseaudio,
   nix-update-script,
 }:
 stdenv.mkDerivation rec {
@@ -26,6 +29,15 @@ stdenv.mkDerivation rec {
     nodejs
     makeWrapper
     copyDesktopItems
+    # legcord uses venmic, which is a shipped as a prebuilt node module
+    # and needs to be patched
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    libpulseaudio
+    pipewire
+    (lib.getLib stdenv.cc.cc)
   ];
 
   pnpmDeps = pnpm_9.fetchDeps {
@@ -40,6 +52,15 @@ stdenv.mkDerivation rec {
 
     pnpm build
 
+    # Replicating the build step to copy venmic from the vendored node module manually,
+    # since the install script does not do this for whatever reason
+    mkdir ./dist
+    cp ./node_modules/@vencord/venmic/prebuilds/venmic-addon-linux-x64/node-napi-v7.node ./dist/venmic-x64.node
+    cp ./node_modules/@vencord/venmic/prebuilds/venmic-addon-linux-arm64/node-napi-v7.node ./dist/venmic-arm64.node
+
+    # Patch venmic before putting it into the ASAR archive
+    autoPatchelf ./dist
+
     npm exec electron-builder -- \
       --dir \
       -c.electronDist="${electron_34.dist}" \
