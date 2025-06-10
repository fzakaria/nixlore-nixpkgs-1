From: "CnTeng" <rxsnakepi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opentofu-ls: rename to tofu-ls
Date: Tue, 10 Jun 2025 13:46:26 +0000
Message-ID: <415582.patch.ca2feddd846a@nixpkgs.nixlore.dev>
In-Reply-To: <415582@nixpkgs.nixlore.dev>
References: <415582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415582/commits/ca2feddd846abc089422daca50faac105e1e30b7
X-GitHub-Login: CnTeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentofu-ls/package.nix | 61 -------------------------
 pkgs/by-name/to/tofu-ls/package.nix     | 60 ++++++++++++++++++++++++
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 61 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/op/opentofu-ls/package.nix
 create mode 100644 pkgs/by-name/to/tofu-ls/package.nix

diff --git a/pkgs/by-name/op/opentofu-ls/package.nix b/pkgs/by-name/op/opentofu-ls/package.nix
deleted file mode 100644
index 0f478c6885f1..000000000000
--- a/pkgs/by-name/op/opentofu-ls/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  versionCheckHook,
-  unstableGitUpdater,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "tofu-ls";
-  version = "0.0.2";
-
-  src = fetchFromGitHub {
-    owner = "opentofu";
-    repo = "tofu-ls";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ioUhESBnGhVxeJQ+0lZ4tjfCWbc3mS2o584EXuXIqso=";
-  };
-
-  vendorHash = "sha256-rUvqIebAhnR9b/RAiW8Md/D8NgDDKro1XodXSCtstjA=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X 'main.rawVersion=${finalAttrs.version}'"
-  ];
-
-  checkFlags =
-    let
-      skippedTests = [
-        # Require network access
-        "TestCompletion_moduleWithValidData"
-        "TestCompletion_multipleModulesWithValidData"
-        "TestCompletion_multipleModulesWithValidData"
-        "TestExec_cancel"
-        "TestLangServer_DidChangeWatchedFiles_moduleInstalled"
-        "TestLangServer_workspace_symbol_basic"
-        "TestLangServer_workspace_symbol_missing"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
-
-  __darwinAllowLocalNetworking = true;
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-  versionCheckProgram = "${placeholder "out"}/bin/tofu-ls";
-  versionCheckProgramArg = "--version";
-
-  passthru = {
-    updateScript = unstableGitUpdater { };
-  };
-
-  meta = {
-    description = "OpenTofu Language Server";
-    homepage = "https://github.com/opentofu/tofu-ls";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-    mainProgram = "tofu-ls";
-  };
-})
diff --git a/pkgs/by-name/to/tofu-ls/package.nix b/pkgs/by-name/to/tofu-ls/package.nix
new file mode 100644
index 000000000000..70e65de3cf17
--- /dev/null
+++ b/pkgs/by-name/to/tofu-ls/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  unstableGitUpdater,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tofu-ls";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "opentofu";
+    repo = "tofu-ls";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ioUhESBnGhVxeJQ+0lZ4tjfCWbc3mS2o584EXuXIqso=";
+  };
+
+  vendorHash = "sha256-rUvqIebAhnR9b/RAiW8Md/D8NgDDKro1XodXSCtstjA=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X 'main.rawVersion=${finalAttrs.version}'"
+  ];
+
+  checkFlags =
+    let
+      skippedTests = [
+        # Require network access
+        "TestCompletion_moduleWithValidData"
+        "TestCompletion_multipleModulesWithValidData"
+        "TestCompletion_multipleModulesWithValidData"
+        "TestExec_cancel"
+        "TestLangServer_DidChangeWatchedFiles_moduleInstalled"
+        "TestLangServer_workspace_symbol_basic"
+        "TestLangServer_workspace_symbol_missing"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = {
+    description = "OpenTofu Language Server";
+    homepage = "https://github.com/opentofu/tofu-ls";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "tofu-ls";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2ec215065942..39f0092a242b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1448,6 +1448,7 @@ mapAliases {
   openssl_3_0 = openssl_3; # Added 2022-06-27
   opensycl = lib.warnOnInstantiate "'opensycl' has been renamed to 'adaptivecpp'" adaptivecpp; # Added 2024-12-04
   opensyclWithRocm = lib.warnOnInstantiate "'opensyclWithRocm' has been renamed to 'adaptivecppWithRocm'" adaptivecppWithRocm; # Added 2024-12-04
+  opentofu-ls = lib.warnOnInstantiate "'opentofu-ls' has been renamed to 'tofu-ls'" tofu-ls; # Added 2025-06-10
   openvdb_11 = throw "'openvdb_11' has been removed in favor of the latest version'"; # Added 2025-05-03
   opera = throw "'opera' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
   orchis = throw "'orchis' has been renamed to/replaced by 'orchis-theme'"; # Converted to throw 2024-10-17
