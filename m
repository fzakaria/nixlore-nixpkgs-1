From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-utils: allow lldb to be used as vscode extension again
Date: Sun, 14 Apr 2024 14:21:42 +0000
Message-ID: <304039.patch.5924e231b7ba@nixpkgs.nixlore.dev>
In-Reply-To: <304039@nixpkgs.nixlore.dev>
References: <304039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304039/commits/5924e231b7bad42a56c2bcf0909ef163e246fac9
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/vscode-utils.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
index 940a39a21762..723d1e8ef12c 100644
--- a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
@@ -108,17 +108,17 @@ let
 
   toExtensionJsonEntry = ext: rec {
     identifier = {
-      id = ext.vscodeExtUniqueId;
+      id = ext.vscodeExtUniqueId or (lib.head (lib.attrNames (builtins.readDir "${ext}/share/vscode/extensions")));
       uuid = "";
     };
 
-    version = ext.version;
+    version = ext.version or (lib.getversion ext.name);
 
     relativeLocation = ext.vscodeExtUniqueId;
 
     location = {
       "$mid" = 1;
-      fsPath = ext.outPath + "/share/vscode/extensions/${ext.vscodeExtUniqueId}";
+      fsPath = "${ext.outPath}/share/vscode/extensions/${identifier.id}";
       path = location.fsPath;
       scheme = "file";
     };
@@ -126,7 +126,7 @@ let
     metadata = {
       id = "";
       publisherId = "";
-      publisherDisplayName = ext.vscodeExtPublisher;
+      publisherDisplayName = ext.vscodeExtPublisher or (lib.head (lib.splitString ''\.'' identifier.id));
       targetPlatform = "undefined";
       isApplicationScoped = false;
       updated = false;
