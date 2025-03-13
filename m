From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vscode-extensions-update-script: init
Date: Thu, 13 Mar 2025 18:27:36 +0000
Message-ID: <389585.patch.4f1a07bad811@nixpkgs.nixlore.dev>
In-Reply-To: <389585@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585/commits/4f1a07bad811fa2c4a3c17eb57252ad22683acf2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode-extensions-update-script.nix             | 13 +++++++++++++
 pkgs/top-level/all-packages.nix                     |  3 +++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/vs/vscode-extensions-update/vscode-extensions-update-script.nix

diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode-extensions-update-script.nix b/pkgs/by-name/vs/vscode-extensions-update/vscode-extensions-update-script.nix
new file mode 100644
index 000000000000..af432feb58e4
--- /dev/null
+++ b/pkgs/by-name/vs/vscode-extensions-update/vscode-extensions-update-script.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  vscode-extensions-update,
+}:
+
+{
+  attrPath ? null,
+  extraArgs ? [ ],
+}:
+
+[ "${lib.getExe vscode-extensions-update}" ]
+++ lib.optionals (attrPath != null) [ attrPath ]
+++ extraArgs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 174a802f54fc..77ab7b0cbe17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15144,6 +15144,9 @@ with pkgs;
 
   vscode-extensions = recurseIntoAttrs (callPackage ../applications/editors/vscode/extensions { });
 
+
+  vscode-extensions-update-script = callPackage ../by-name/vs/vscode-extensions-update/vscode-extensions-update-script.nix { };
+
   vscode-js-debug = callPackage ../by-name/vs/vscode-js-debug/package.nix {
     inherit (darwin.apple_sdk.frameworks) AppKit Security;
   };
