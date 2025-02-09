From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu-ls: init at 0-unstable-2025-01-01
Date: Sun, 09 Feb 2025 22:48:16 +0000
Message-ID: <380748.patch.ece2248c2c58@nixpkgs.nixlore.dev>
In-Reply-To: <380748@nixpkgs.nixlore.dev>
References: <380748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380748/commits/ece2248c2c5869f13e1cbbd98770d5bc0d9bc486
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentofu-ls/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/op/opentofu-ls/package.nix

diff --git a/pkgs/by-name/op/opentofu-ls/package.nix b/pkgs/by-name/op/opentofu-ls/package.nix
new file mode 100644
index 000000000000..f1553f90d567
--- /dev/null
+++ b/pkgs/by-name/op/opentofu-ls/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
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
+  checkFlags =
+    let
+      skippedTests = [
+        # Requires external hashicorp dependencies
+        "TestLangServer_DidChangeWatchedFiles_moduleInstalled"
+        "TestCompletion_moduleWithValidData"
+        "TestCompletion_multipleModulesWithValidData"
+        "TestExec_cancel"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  meta = {
+    description = "OpenTofu Language Server";
+    homepage = "https://github.com/opentofu/opentofu-ls";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "opentofu-ls";
+  };
+}
