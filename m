From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.charliermarsh.ruff: add update script
Date: Sun, 30 Mar 2025 23:27:35 +0000
Message-ID: <394747.patch.593aaf96ced4@nixpkgs.nixlore.dev>
In-Reply-To: <394747@nixpkgs.nixlore.dev>
References: <394747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394747/commits/593aaf96ced4a7a501ea4d75833b9e9a30bf7a27
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/charliermarsh.ruff/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
index 6ce15d642613..a4f604d11ec5 100644
--- a/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/charliermarsh.ruff/default.nix
@@ -3,6 +3,7 @@
   lib,
   vscode-utils,
   ruff,
+  vscode-extensions-update-script,
 }:
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -32,7 +33,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
       publisher = "charliermarsh";
       version = "2025.14.0";
     }
-    // sources.${stdenvNoCC.system} or (throw "Unsupported system ${stdenvNoCC.system}");
+    // sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
 
   postInstall = ''
     test -x "$out/$installPrefix/bundled/libs/bin/ruff" || {
@@ -43,12 +45,20 @@ vscode-utils.buildVscodeMarketplaceExtension {
     ln -sf ${lib.getExe ruff} "$out/$installPrefix/bundled/libs/bin/ruff"
   '';
 
+  passthru.updateScript = vscode-extensions-update-script { extraArgs = [ "--platforms" ]; };
+
   meta = {
     license = lib.licenses.mit;
     changelog = "https://marketplace.visualstudio.com/items/charliermarsh.ruff/changelog";
     description = "Visual Studio Code extension with support for the Ruff linter";
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=charliermarsh.ruff";
     homepage = "https://github.com/astral-sh/ruff-vscode";
+    platforms = [
+      "aarch64-linux"
+      "aarch64-darwin"
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
     maintainers = [ lib.maintainers.azd325 ];
   };
 }
