From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.2029 -> 0.3.2308
Date: Tue, 18 Feb 2025 08:25:01 +0000
Message-ID: <383049.patch.e5719fa13af4@nixpkgs.nixlore.dev>
In-Reply-To: <383049@nixpkgs.nixlore.dev>
References: <383049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383049/commits/e5719fa13af464ec21c2d7eb57efd86cb6e2d015
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/rust-lang.rust-analyzer/default.nix   | 6 +++---
 .../vscode/extensions/rust-lang.rust-analyzer/version.txt   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
index e1318e4f43ec..5abec4f2f08c 100644
--- a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
@@ -22,20 +22,20 @@ let
   # Use the plugin version as in vscode marketplace, updated by update script.
   inherit (vsix) version;
 
-  releaseTag = "2024-07-08";
+  releaseTag = "2025-02-17";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "rust-analyzer";
     rev = releaseTag;
-    hash = "sha256-STmaV9Zu74QtkGGrbr9uMhskwagfCjJqOAYapXabiuk=";
+    hash = "sha256-i76MMFSkCr4kDwurK8CACwZq7qEgVEgIzkOr2kiuAKk=";
   };
 
   vsix = buildNpmPackage {
     inherit pname releaseTag;
     version = lib.trim (lib.readFile ./version.txt);
     src = "${src}/editors/code";
-    npmDepsHash = "sha256-EtkgnNOAKDQP7BDHI667SPu73tYrz1Hq6TmeeObXnf4=";
+    npmDepsHash = "sha256-0frOGphtzO6z8neSEYfjyRYrM6zEO3wId/TACblZkxM=";
     buildInputs = [
       pkgsBuildBuild.libsecret
     ];
diff --git a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/version.txt b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/version.txt
index 97f29c933097..00f4e21a2312 100644
--- a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/version.txt
+++ b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/version.txt
@@ -1 +1 @@
-0.3.2029
+0.3.2308
