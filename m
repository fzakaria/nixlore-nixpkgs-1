From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tflint: moved to by-name
Date: Mon, 23 Sep 2024 02:52:02 +0000
Message-ID: <343856.patch.373cbc318a41@nixpkgs.nixlore.dev>
In-Reply-To: <343856@nixpkgs.nixlore.dev>
References: <343856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343856/commits/373cbc318a4156578e70d1b6135c6f3cb772d696
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tflint/package.nix            | 63 +++++++++++++++++++
 .../tools/analysis/tflint/default.nix         | 63 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 63 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/tf/tflint/package.nix
 delete mode 100644 pkgs/development/tools/analysis/tflint/default.nix

diff --git a/pkgs/by-name/tf/tflint/package.nix b/pkgs/by-name/tf/tflint/package.nix
new file mode 100644
index 000000000000..5ec4650a11a6
--- /dev/null
+++ b/pkgs/by-name/tf/tflint/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  runCommand,
+  makeWrapper,
+  tflint,
+  tflint-plugins,
+  symlinkJoin,
+}:
+
+let
+  pname = "tflint";
+  version = "0.52.0";
+in
+buildGoModule {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "terraform-linters";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-H27krznCX00F0EZ4ahdsMVh+wcAAUC/ErQac9Y4QaJs=";
+  };
+
+  vendorHash = "sha256-jTwzheC/BtcuLGwtLanOccbidOPCHmqxJ4Mwhsid6jY=";
+
+  doCheck = false;
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.withPlugins =
+    plugins:
+    let
+      actualPlugins = plugins tflint-plugins;
+      pluginDir = symlinkJoin {
+        name = "tflint-plugin-dir";
+        paths = [ actualPlugins ];
+      };
+    in
+    runCommand "tflint-with-plugins"
+      {
+        nativeBuildInputs = [ makeWrapper ];
+      }
+      ''
+        makeWrapper ${tflint}/bin/tflint $out/bin/tflint \
+          --set TFLINT_PLUGIN_DIR "${pluginDir}"
+      '';
+
+  meta = {
+    description = "Terraform linter focused on possible errors, best practices, and so on";
+    mainProgram = "tflint";
+    homepage = "https://github.com/terraform-linters/tflint";
+    changelog = "https://github.com/terraform-linters/tflint/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+}
diff --git a/pkgs/development/tools/analysis/tflint/default.nix b/pkgs/development/tools/analysis/tflint/default.nix
deleted file mode 100644
index 5ec4650a11a6..000000000000
--- a/pkgs/development/tools/analysis/tflint/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  runCommand,
-  makeWrapper,
-  tflint,
-  tflint-plugins,
-  symlinkJoin,
-}:
-
-let
-  pname = "tflint";
-  version = "0.52.0";
-in
-buildGoModule {
-  inherit pname version;
-
-  src = fetchFromGitHub {
-    owner = "terraform-linters";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-H27krznCX00F0EZ4ahdsMVh+wcAAUC/ErQac9Y4QaJs=";
-  };
-
-  vendorHash = "sha256-jTwzheC/BtcuLGwtLanOccbidOPCHmqxJ4Mwhsid6jY=";
-
-  doCheck = false;
-
-  subPackages = [ "." ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  passthru.withPlugins =
-    plugins:
-    let
-      actualPlugins = plugins tflint-plugins;
-      pluginDir = symlinkJoin {
-        name = "tflint-plugin-dir";
-        paths = [ actualPlugins ];
-      };
-    in
-    runCommand "tflint-with-plugins"
-      {
-        nativeBuildInputs = [ makeWrapper ];
-      }
-      ''
-        makeWrapper ${tflint}/bin/tflint $out/bin/tflint \
-          --set TFLINT_PLUGIN_DIR "${pluginDir}"
-      '';
-
-  meta = {
-    description = "Terraform linter focused on possible errors, best practices, and so on";
-    mainProgram = "tflint";
-    homepage = "https://github.com/terraform-linters/tflint";
-    changelog = "https://github.com/terraform-linters/tflint/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ momeemt ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 587c69d8ed05..bb6433d72512 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18803,8 +18803,6 @@ with pkgs;
 
   time-ghc-modules = callPackage ../development/tools/time-ghc-modules { };
 
-  tflint = callPackage ../development/tools/analysis/tflint { };
-
   tflint-plugins = recurseIntoAttrs (
     callPackage ../development/tools/analysis/tflint-plugins { }
   );
