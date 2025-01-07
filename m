From: "Sami Liedes" <sami.liedes@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-remote-ssh: Use $VSCODE_AGENT_FOLDER instead of ~/.vscode-server
Date: Tue, 07 Jan 2025 16:00:50 +0000
Message-ID: <371839.patch.b1c4f6f89181@nixpkgs.nixlore.dev>
In-Reply-To: <371839@nixpkgs.nixlore.dev>
References: <371839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371839/commits/b1c4f6f89181e50cff2354be512e58469155ad3b
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes remote ssh on vscode insiders where the path is
~/.vscode-server-insiders instead of ~/.vscode-server. (#371686)
---
 .../extensions/ms-vscode-remote.remote-ssh/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
index 20a8769d9047..ecaaa5754bbc 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
@@ -19,7 +19,7 @@ let
     # Use Node from nixpkgs for NixOS hosts
     #
 
-    serverDir="$HOME/.vscode-server/bin/$COMMIT_ID"
+    serverDir="$VSCODE_AGENT_FOLDER/bin/$COMMIT_ID"
     serverNode="$serverDir/node"
     echo "VS Code Node: $serverNode"
 
@@ -67,12 +67,12 @@ let
     ${lib.optionalString useLocalExtensions ''
       # Use local extensions
       if [ -d $HOME/.vscode/extensions ]; then
-        if [ -e $HOME/.vscode-server/extensions ]; then
-          mv $HOME/.vscode-server/extensions $HOME/.vscode-server/extensions.bak
+        if [ -e $VSCODE_AGENT_FOLDER/extensions ]; then
+          mv $VSCODE_AGENT_FOLDER/extensions $VSCODE_AGENT_FOLDER/extensions.bak
         fi
 
-        mkdir -p $HOME/.vscode-server
-        ln -s $HOME/.vscode/extensions $HOME/.vscode-server/extensions
+        mkdir -p $VSCODE_AGENT_FOLDER
+        ln -s $HOME/.vscode/extensions $VSCODE_AGENT_FOLDER/extensions
       fi
     ''}
 
