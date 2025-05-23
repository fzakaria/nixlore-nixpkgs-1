From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfn-changeset-viewer: init at 0.1.0
Date: Fri, 23 May 2025 16:56:05 +0000
Message-ID: <410231.patch.d226c3fe88ac@nixpkgs.nixlore.dev>
In-Reply-To: <410231@nixpkgs.nixlore.dev>
References: <410231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410231/commits/d226c3fe88ac6477118599d7d0ec3408adf64e77
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cf/cfn-changeset-viewer/package.nix       | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/cf/cfn-changeset-viewer/package.nix

diff --git a/pkgs/by-name/cf/cfn-changeset-viewer/package.nix b/pkgs/by-name/cf/cfn-changeset-viewer/package.nix
new file mode 100644
index 000000000000..c959984b33ee
--- /dev/null
+++ b/pkgs/by-name/cf/cfn-changeset-viewer/package.nix
@@ -0,0 +1,39 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+  versionCheckHook,
+}:
+
+buildNpmPackage rec {
+  pname = "cfn-changeset-viewer";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "trek10inc";
+    repo = "cfn-changeset-viewer";
+    tag = version;
+    hash = "sha256-ONgjU07wyC1NoNtTsQO5LbVQiC8gsHqsyYv3Upc0hWQ=";
+  };
+
+  npmDepsHash = "sha256-ICaGtofENMaAjk/KGRn8RgpMAICSttx4AIcbi1HsW8Q=";
+
+  dontNpmBuild = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "CLI to view the changes calculated in a CloudFormation ChangeSet in a more human-friendly way";
+    homepage = "https://github.com/trek10inc/cfn-changeset-viewer";
+    license = lib.licenses.mit;
+    mainProgram = "cfn-changeset-viewer";
+    maintainers = with lib.maintainers; [ surfaceflinger ];
+  };
+}
