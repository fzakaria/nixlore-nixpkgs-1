From: "installer" <installer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extension.johnpapa.winteriscoming: init at 1.4.4
Date: Thu, 06 Mar 2025 20:25:12 +0000
Message-ID: <387716.patch.e3ec614d7b3e@nixpkgs.nixlore.dev>
In-Reply-To: <387716@nixpkgs.nixlore.dev>
References: <387716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387716/commits/e3ec614d7b3e910604b6a7db1a9c7e5c37ba1c47
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix       |  2 ++
 .../johnpapa.winteriscoming/default.nix         | 17 +++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/johnpapa.winteriscoming/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index da20ebd26ea0..fce9cce3f578 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2808,6 +2808,8 @@ let
         };
       };
 
+      johnpapa.winteriscoming = callPackage ./johnpapa.winteriscoming { };
+
       jgclark.vscode-todo-highlight = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-todo-highlight";
diff --git a/pkgs/applications/editors/vscode/extensions/johnpapa.winteriscoming/default.nix b/pkgs/applications/editors/vscode/extensions/johnpapa.winteriscoming/default.nix
new file mode 100644
index 000000000000..33f9759fe054
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/johnpapa.winteriscoming/default.nix
@@ -0,0 +1,17 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "winteriscoming";
+    publisher = "johnpapa";
+    version = "1.4.4";
+    hash = "sha256-47zCB7VDj+gYXUeblbNsWnGMJt4U4UMyqU1NYTmz2Jc=";
+  };
+  meta = {
+    description = "Preferred dark/light themes by John Papa";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=johnpapa.winteriscoming";
+    homepage = "https://github.com/johnpapa/vscode-winteriscoming";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.therobot2105 ];
+  };
+}
