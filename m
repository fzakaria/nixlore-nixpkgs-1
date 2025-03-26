From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-utils.buildVscodeExtension: support alternative installPhase and sourceRoot
Date: Wed, 26 Mar 2025 19:51:43 +0000
Message-ID: <393486.patch.66c759bd1d88@nixpkgs.nixlore.dev>
In-Reply-To: <393486@nixpkgs.nixlore.dev>
References: <393486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393486/commits/66c759bd1d88dfda209d16dcf8c2b10db3c34f2e
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/vscode-utils.nix  | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
index acea5cb1a229..8d1e2392c0c1 100644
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
 
