From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vscode-with-extensions: add propagatedExtensions feature
Date: Thu, 10 Jul 2025 15:42:45 +0000
Message-ID: <424081.patch.31a99c4080b3@nixpkgs.nixlore.dev>
In-Reply-To: <424081@nixpkgs.nixlore.dev>
References: <424081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424081/commits/31a99c4080b3463ee4589e26fa3d1359c28d72d7
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows extensions to declare that another extension must be installed alongside itself
---
 .../applications/editors/vscode/with-extensions.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
index 5097d177d624..f1dda266e90d 100644
--- a/pkgs/applications/editors/vscode/with-extensions.nix
+++ b/pkgs/applications/editors/vscode/with-extensions.nix
@@ -52,18 +52,27 @@
 
 let
   inherit (vscode) executableName longName;
+  # This is expensive but I don't see a better way of doing this
+  vscodeExtensions' = (
+    lib.converge (
+      extensions:
+      lib.sort (a: b: a.outPath < b.outPath) (
+        lib.unique (extensions ++ lib.concatMap (x: x.propagatedExtensions or [ ]) extensions)
+      )
+    ) vscodeExtensions
+  );
   wrappedPkgVersion = lib.getVersion vscode;
   wrappedPkgName = lib.removeSuffix "-${wrappedPkgVersion}" vscode.name;
 
   extensionJsonFile = writeTextFile {
     name = "vscode-extensions-json";
     destination = "/share/vscode/extensions/extensions.json";
-    text = vscode-utils.toExtensionJson vscodeExtensions;
+    text = vscode-utils.toExtensionJson vscodeExtensions';
   };
 
   combinedExtensionsDrv = buildEnv {
     name = "vscode-extensions";
-    paths = vscodeExtensions ++ [ extensionJsonFile ];
+    paths = vscodeExtensions' ++ [ extensionJsonFile ];
   };
 
   extensionsFlag = ''
