From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu-ls: init at 0-unstable-2025-01-01
Date: Thu, 13 Feb 2025 13:43:57 +0000
Message-ID: <381757.patch.e961af0d1293@nixpkgs.nixlore.dev>
In-Reply-To: <381757@nixpkgs.nixlore.dev>
References: <381757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381757/commits/e961af0d12930feb8d529059d10965a8e39bd822
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentofu-ls/package.nix | 55 +++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/op/opentofu-ls/package.nix

diff --git a/pkgs/by-name/op/opentofu-ls/package.nix b/pkgs/by-name/op/opentofu-ls/package.nix
new file mode 100644
index 000000000000..37d5e220f2a6
--- /dev/null
+++ b/pkgs/by-name/op/opentofu-ls/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  unstableGitUpdater,
+}:
+
+buildGoModule {
+  pname = "opentofu-ls";
+  version = "0-unstable-2025-01-01";
+
+  src = fetchFromGitHub {
+    owner = "opentofu";
+    repo = "opentofu-ls";
+    rev = "e6fe83c83107728dd39bb9324b8e1ecc31ad44d3";
+    hash = "sha256-3d/vlW+U1YrGR34edyaMZmV6HaMra0yDCgnQwkQGzuY=";
+  };
+
+  vendorHash = "sha256-CrbLqcwPXHB80m4VhqrC8j5VhU2BUeuNy87+bc+Bq6I=";
+
+  ldflags = [
+    "-s"
+    "-w"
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
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = {
+    description = "OpenTofu Language Server";
+    homepage = "https://github.com/opentofu/opentofu-ls";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "opentofu-ls";
+  };
+}
