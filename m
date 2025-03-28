From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-utils.buildVscodeExtension: support alternative installPhase and sourceRoot
Date: Fri, 28 Mar 2025 03:28:09 +0000
Message-ID: <393890.patch.abd17c1f5f33@nixpkgs.nixlore.dev>
In-Reply-To: <393890@nixpkgs.nixlore.dev>
References: <393890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393890/commits/abd17c1f5f33562ff89eace36588af89a327b123
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66c759bd1d88dfda209d16dcf8c2b10db3c34f2e)
---
 .../editors/vscode/extensions/vscode-utils.nix  | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
index ddf705e27e9c..805667d7be68 100644
--- a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
@@ -36,7 +36,7 @@ let
         nativeBuildInputs ? [ ],
         passthru ? { },
         ...
-      }:
+      }@args:
       {
         pname = "vscode-extension-${pname}";
 
@@ -53,21 +53,22 @@ let
 
         # Some .vsix files contain other directories (e.g., `package`) that we don't use.
         # If other directories are present but `sourceRoot` is unset, the unpacker phase fails.
-        sourceRoot = "extension";
+        sourceRoot = args.sourceRoot or "extension";
 
         # This cannot be removed, it is used by some extensions.
         installPrefix = "share/vscode/extensions/${vscodeExtUniqueId}";
 
         nativeBuildInputs = [ unzip ] ++ nativeBuildInputs;
 
-        installPhase = ''
-          runHook preInstall
+        installPhase =
+          args.installPhase or ''
+            runHook preInstall
 
-          mkdir -p "$out/$installPrefix"
-          find . -mindepth 1 -maxdepth 1 | xargs -d'\n' mv -t "$out/$installPrefix/"
+            mkdir -p "$out/$installPrefix"
+            find . -mindepth 1 -maxdepth 1 | xargs -d'\n' mv -t "$out/$installPrefix/"
 
-          runHook postInstall
-        '';
+            runHook postInstall
+          '';
       };
   };
 
