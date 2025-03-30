From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-language-packs: add update script
Date: Sun, 30 Mar 2025 15:35:39 +0000
Message-ID: <394647.patch.e5d39233ec75@nixpkgs.nixlore.dev>
In-Reply-To: <394647@nixpkgs.nixlore.dev>
References: <394647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394647/commits/e5d39233ec754c59a3bf6ca205dbef749ebef007
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/language-packs.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/language-packs.nix b/pkgs/applications/editors/vscode/extensions/language-packs.nix
index 6c522acaa1fd..cd9050c54555 100644
--- a/pkgs/applications/editors/vscode/extensions/language-packs.nix
+++ b/pkgs/applications/editors/vscode/extensions/language-packs.nix
@@ -1,4 +1,10 @@
-{ lib, vscode-utils }:
+{
+  lib,
+  vscode-utils,
+  writeShellScript,
+  nix-update,
+  vscode-extensions-update,
+}:
 
 with vscode-utils;
 
@@ -16,6 +22,14 @@ let
         publisher = "MS-CEINTL";
         inherit version sha256;
       };
+      passthru.updateScript = lib.optionalAttrs (language == "fr") (
+        writeShellScript "vscode-language-packs-update-script" ''
+          ${lib.getExe vscode-extensions-update} vscode-extensions.ms-ceintl.vscode-language-pack-fr --override-filename "pkgs/applications/editors/vscode/extensions/language-packs.nix"
+          for lang in cs de es it ja ko pt-br qps-ploc ru tr zh-hans zh-hant; do
+            ${lib.getExe nix-update} --version "skip" "vscode-extensions.ms-ceintl.vscode-language-pack-$lang" --override-filename "pkgs/applications/editors/vscode/extensions/language-packs.nix"
+          done
+        ''
+      );
       meta = {
         license = lib.licenses.mit;
       };
