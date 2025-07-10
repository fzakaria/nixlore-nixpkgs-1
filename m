From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vscode-extensions.reditorsupport.r-syntax: init at 0.1.3
Date: Thu, 10 Jul 2025 15:42:46 +0000
Message-ID: <424081.patch.7f8275b48afb@nixpkgs.nixlore.dev>
In-Reply-To: <424081@nixpkgs.nixlore.dev>
References: <424081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424081/commits/7f8275b48afb130eec1a4792f5912f8beea99327
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6ab87df26539..0c0cf44beceb 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4051,6 +4051,22 @@ let
 
       reditorsupport.r = callPackage ./reditorsupport.r { };
 
+      reditorsupport.r-syntax = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "r-syntax";
+          publisher = "reditorsupport";
+          version = "0.1.3";
+          hash = "sha256-grkfkmyERVUkB8kSH+NPd2Mv4WF/h/obw8ebmxPx5zU=";
+        };
+        meta = {
+          description = "Syntax highlighter for R";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=reditorsupport.r-syntax";
+          homepage = "https://github.com/REditorSupport/vscode-R-syntax";
+          license = lib.licenses.mit;
+          maintainers = [ lib.maintainers.pandapip1 ];
+        };
+      };
+
       reloadedextensions.reloaded-cpp = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "reloaded-cpp";
