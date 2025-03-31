From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: 0.244.0 -> 0.245.0
Date: Mon, 31 Mar 2025 10:57:18 +0000
Message-ID: <394869.patch.7d02bb4882d1@nixpkgs.nixlore.dev>
In-Reply-To: <394869@nixpkgs.nixlore.dev>
References: <394869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394869/commits/7d02bb4882d1c52694ce190c445e2cd112df85a8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/databricks/cli/compare/v0.244.0...v0.245.0

Changelog: https://github.com/databricks/cli/releases/tag/v0.245.0
---
 pkgs/by-name/da/databricks-cli/package.nix | 45 +++++++++++++++++-----
 1 file changed, 35 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index c443c30e51ec..c339d01ea28d 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -4,20 +4,28 @@
   fetchFromGitHub,
   gitMinimal,
   python3,
+  versionCheckHook,
+  nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "databricks-cli";
-  version = "0.244.0";
+  version = "0.245.0";
 
   src = fetchFromGitHub {
     owner = "databricks";
     repo = "cli";
-    rev = "v${version}";
-    hash = "sha256-TGbmGAS3hS9m6CNTtHQ0N3Fz6Ei+ry06enfYtWK/xOw=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-4EWBDfDCiOF9LcON5XT77kNcAXBd57ZjsSGB+hzRgOw=";
   };
 
-  vendorHash = "sha256-W1tAFLSy5rX07Dkj+r+T6whbuTevpxxtakG2caUdWJQ=";
+  # Otherwise these tests fail asserting that the version is 0.0.0-dev
+  postPatch = ''
+    substituteInPlace bundle/deploy/terraform/init_test.go \
+      --replace-fail "cli/0.0.0-dev" "cli/${finalAttrs.version}"
+  '';
+
+  vendorHash = "sha256-XkUkCraKR9AP0lRZa+u1YMWzLZV+xxWZgbAlxkVjsXM=";
 
   excludedPackages = [
     "bundle/internal"
@@ -25,6 +33,10 @@ buildGoModule rec {
     "integration"
   ];
 
+  ldflags = [
+    "-X github.com/databricks/cli/internal/build.buildVersion=${finalAttrs.version}"
+  ];
+
   postBuild = ''
     mv "$GOPATH/bin/cli" "$GOPATH/bin/databricks"
   '';
@@ -60,15 +72,28 @@ buildGoModule rec {
     git remote add origin https://github.com/databricks/cli.git
   '';
 
-  meta = with lib; {
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/databricks";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
     description = "Databricks CLI";
     mainProgram = "databricks";
     homepage = "https://github.com/databricks/cli";
-    changelog = "https://github.com/databricks/cli/releases/tag/v${version}";
-    license = licenses.databricks;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/databricks/cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.databricks;
+    maintainers = with lib.maintainers; [
       kfollesdal
       taranarmo
     ];
   };
-}
+})
