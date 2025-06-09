From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] masterpdfeditor: add update script
Date: Mon, 09 Jun 2025 00:07:54 +0000
Message-ID: <415143.patch.2c4021e51614@nixpkgs.nixlore.dev>
In-Reply-To: <415143@nixpkgs.nixlore.dev>
References: <415143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415143/commits/2c4021e516141fb8f3d3332be282a0ab7a2348b0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/masterpdfeditor/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ma/masterpdfeditor/package.nix b/pkgs/by-name/ma/masterpdfeditor/package.nix
index 878352ee473c..abb6f029c140 100644
--- a/pkgs/by-name/ma/masterpdfeditor/package.nix
+++ b/pkgs/by-name/ma/masterpdfeditor/package.nix
@@ -7,6 +7,9 @@
   lib,
   libsForQt5,
   pkcs11helper,
+  common-updater-scripts,
+  nix-update,
+  writeShellScript,
 }:
 
 stdenv.mkDerivation rec {
@@ -69,6 +72,12 @@ stdenv.mkDerivation rec {
     patchelf $out/opt/masterpdfeditor/masterpdfeditor5 --add-needed libsmime3.so
   '';
 
+  passthru.updateScript = writeShellScript "update-masterpdfeditor" ''
+    latestVersion=$(curl -s https://code-industry.net/downloads/ | grep -A1 "fa-linux" | grep -oP 'Version\s+\K[\d.]+' | head -n 1)
+    ${lib.getExe nix-update} masterpdfeditor --version $latestVersion --system x86_64-linux
+    ${lib.getExe' common-updater-scripts "update-source-version"} masterpdfeditor $latestVersion --system=aarch64-linux --ignore-same-version
+  '';
+
   meta = {
     description = "Master PDF Editor";
     homepage = "https://code-industry.net/free-pdf-editor/";
