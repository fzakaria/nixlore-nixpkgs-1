From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-utils.buildVscodeExtension: set passthru.updateScript default to vscode-extension-update-script
Date: Mon, 05 May 2025 22:37:32 +0000
Message-ID: <404503.patch.ee87d6ee0d70@nixpkgs.nixlore.dev>
In-Reply-To: <404503@nixpkgs.nixlore.dev>
References: <404503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404503/commits/ee87d6ee0d7015ee0c11926543bedc39795d36ac
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/vscode-utils.nix       | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
index 8d1e2392c0c1..f0e8b1ef6305 100644
--- a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
@@ -7,6 +7,7 @@
   vscode,
   unzip,
   jq,
+  vscode-extension-update-script,
 }:
 let
   buildVscodeExtension = lib.extendMkDerivation {
@@ -40,9 +41,14 @@ let
       {
         pname = "vscode-extension-${pname}";
 
-        passthru = passthru // {
-          inherit vscodeExtPublisher vscodeExtName vscodeExtUniqueId;
-        };
+        passthru =
+          {
+            updateScript = vscode-extension-update-script { };
+          }
+          // passthru
+          // {
+            inherit vscodeExtPublisher vscodeExtName vscodeExtUniqueId;
+          };
 
         inherit
           configurePhase
