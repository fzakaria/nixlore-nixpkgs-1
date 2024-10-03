From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clean-css-cli: moved to by-name
Date: Thu, 03 Oct 2024 12:53:34 +0000
Message-ID: <346160.patch.e0945356c781@nixpkgs.nixlore.dev>
In-Reply-To: <346160@nixpkgs.nixlore.dev>
References: <346160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346160/commits/e0945356c781ee6a5f2ed532f6e9906e626f8037
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clean-css-cli/package.nix     | 32 +++++++++++++++++++
 .../tools/clean-css-cli/default.nix           | 32 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/cl/clean-css-cli/package.nix
 delete mode 100644 pkgs/development/tools/clean-css-cli/default.nix

diff --git a/pkgs/by-name/cl/clean-css-cli/package.nix b/pkgs/by-name/cl/clean-css-cli/package.nix
new file mode 100644
index 000000000000..195aa7537d1b
--- /dev/null
+++ b/pkgs/by-name/cl/clean-css-cli/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+let
+  version = "5.6.3";
+  src = fetchFromGitHub {
+    owner = "clean-css";
+    repo = "clean-css-cli";
+    rev = "v${version}";
+    hash = "sha256-tsFNcQg55uY2gL5xLLLS6INLlYzbsU6M3hnsYeOFGEw=";
+  };
+in
+buildNpmPackage {
+  pname = "clean-css-cli";
+  inherit version src;
+
+  npmDepsHash = "sha256-uvI9esVVOE18syHUCJpoiDY+Vh3hJO+GsMOTZSYJaxg=";
+
+  dontNpmBuild = true;
+
+  meta = {
+    changelog = "https://github.com/clean-css/clean-css-cli/blob/${src.rev}/History.md";
+    description = "Command-line interface to the clean-css CSS optimization library";
+    homepage = "https://github.com/clean-css/clean-css-cli";
+    license = lib.licenses.mit;
+    mainProgram = "cleancss";
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+}
diff --git a/pkgs/development/tools/clean-css-cli/default.nix b/pkgs/development/tools/clean-css-cli/default.nix
deleted file mode 100644
index 195aa7537d1b..000000000000
--- a/pkgs/development/tools/clean-css-cli/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-let
-  version = "5.6.3";
-  src = fetchFromGitHub {
-    owner = "clean-css";
-    repo = "clean-css-cli";
-    rev = "v${version}";
-    hash = "sha256-tsFNcQg55uY2gL5xLLLS6INLlYzbsU6M3hnsYeOFGEw=";
-  };
-in
-buildNpmPackage {
-  pname = "clean-css-cli";
-  inherit version src;
-
-  npmDepsHash = "sha256-uvI9esVVOE18syHUCJpoiDY+Vh3hJO+GsMOTZSYJaxg=";
-
-  dontNpmBuild = true;
-
-  meta = {
-    changelog = "https://github.com/clean-css/clean-css-cli/blob/${src.rev}/History.md";
-    description = "Command-line interface to the clean-css CSS optimization library";
-    homepage = "https://github.com/clean-css/clean-css-cli";
-    license = lib.licenses.mit;
-    mainProgram = "cleancss";
-    maintainers = with lib.maintainers; [ momeemt ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 131cca72e54e..457115d1fffb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17413,8 +17413,6 @@ with pkgs;
 
   cl-launch = callPackage ../development/tools/misc/cl-launch { };
 
-  clean-css-cli = callPackage ../development/tools/clean-css-cli { };
-
   cloud-nuke = callPackage ../development/tools/cloud-nuke { };
 
   cloudcompare = libsForQt5.callPackage ../applications/graphics/cloudcompare { };
