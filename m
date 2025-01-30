From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.nhoizey.gremlins: move them to a different file
Date: Thu, 30 Jan 2025 21:52:39 +0000
Message-ID: <378131.patch.e3cbf7ac7721@nixpkgs.nixlore.dev>
In-Reply-To: <378131@nixpkgs.nixlore.dev>
References: <378131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378131/commits/e3cbf7ac772121b46a7e73df328485b02a0b9adf
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

inspired by https://github.com/NixOS/nixpkgs/pull/402784#pullrequestreview-2822373244

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 .../editors/vscode/extensions/default.nix     | 17 +----------------
 .../extensions/nhoizey.gremlins/default.nix   | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/nhoizey.gremlins/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index fee7053ca574..43f41079649a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3752,22 +3752,7 @@ let
         };
       };
 
-      nhoizey.gremlins = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "gremlins";
-          publisher = "nhoizey";
-          version = "0.26.0";
-          hash = "sha256-ML04SccSOrj5qY0HHJ5jiNbWkPElU1+zZNSX2i1K2uk=";
-        };
-        meta = {
-          changelog = "https://marketplace.visualstudio.com/items/nhoizey.gremlins/changelog";
-          description = "Reveals some characters that can be harmful because they are invisible or looking like legitimate ones";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=nhoizey.gremlins";
-          homepage = "https://github.com/nhoizey/vscode-gremlins";
-          license = lib.licenses.mit;
-          maintainers = [ lib.maintainers.theobori ];
-        };
-      };
+      nhoizey.gremlins = callPackage ./nhoizey.gremlins { };
 
       nimlang.nimlang = callPackage ./nimlang.nimlang { };
 
diff --git a/pkgs/applications/editors/vscode/extensions/nhoizey.gremlins/default.nix b/pkgs/applications/editors/vscode/extensions/nhoizey.gremlins/default.nix
new file mode 100644
index 000000000000..352a87b7be27
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/nhoizey.gremlins/default.nix
@@ -0,0 +1,19 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "gremlins";
+    publisher = "nhoizey";
+    version = "0.26.0";
+    hash = "sha256-ML04SccSOrj5qY0HHJ5jiNbWkPElU1+zZNSX2i1K2uk=";
+  };
+
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/nhoizey.gremlins/changelog";
+    description = "Reveals some characters that can be harmful because they are invisible or looking like legitimate ones";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=nhoizey.gremlins";
+    homepage = "https://github.com/nhoizey/vscode-gremlins";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.theobori ];
+  };
+}
