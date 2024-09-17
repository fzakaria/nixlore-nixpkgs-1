From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] aws-encryption-sdk-cli: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Tue, 17 Sep 2024 20:07:28 +0000
Message-ID: <342625.patch.560d82a6835e@nixpkgs.nixlore.dev>
In-Reply-To: <342625@nixpkgs.nixlore.dev>
References: <342625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342625/commits/560d82a6835eb01c3a0b0b933209d39627041214
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aw/aws-encryption-sdk-cli/package.nix     | 84 +++++++++++++++++++
 .../admin/aws-encryption-sdk-cli/default.nix  | 80 ------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 84 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
 delete mode 100644 pkgs/tools/admin/aws-encryption-sdk-cli/default.nix

diff --git a/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix b/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
new file mode 100644
index 000000000000..62cda863f0c7
--- /dev/null
+++ b/pkgs/by-name/aw/aws-encryption-sdk-cli/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  aws-encryption-sdk-cli,
+  fetchPypi,
+  nix-update-script,
+  python3,
+  testers,
+}:
+
+let
+  localPython = python3.override {
+    self = localPython;
+    packageOverrides = final: prev: {
+      urllib3 = prev.urllib3.overridePythonAttrs (prev: rec {
+        pyproject = true;
+        version = "1.26.18";
+        nativeBuildInputs = with final; [ setuptools ];
+        src = prev.src.override {
+          inherit version;
+          hash = "sha256-+OzBu6VmdBNFfFKauVW/jGe0XbeZ0VkGYmFxnjKFgKA=";
+        };
+      });
+    };
+  };
+in
+
+localPython.pkgs.buildPythonApplication rec {
+  pname = "aws-encryption-sdk-cli";
+  version = "4.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-gORrscY+Bgmz2FrKdSBd56jP0yuEklytMeA3wr8tTZU=";
+  };
+
+  build-system = with localPython.pkgs; [
+    setuptools
+  ];
+
+  dependencies = with localPython.pkgs; [
+    attrs
+    aws-encryption-sdk
+    base64io
+    setuptools # for pkg_resources
+    urllib3
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = with localPython.pkgs; [
+    mock
+    pytest-mock
+    pytest7CheckHook
+  ];
+
+  disabledTestPaths = [
+    # requires networking
+    "test/integration"
+  ];
+
+  # Upstream did not adapt to pytest 8 yet.
+  pytestFlagsArray = [
+    "-W"
+    "ignore::pytest.PytestRemovedIn8Warning"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = aws-encryption-sdk-cli;
+      command = "aws-encryption-cli --version";
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://aws-encryption-sdk-cli.readthedocs.io/";
+    changelog = "https://github.com/aws/aws-encryption-sdk-cli/blob/v${version}/CHANGELOG.rst";
+    description = "CLI wrapper around aws-encryption-sdk-python";
+    license = licenses.asl20;
+    mainProgram = "aws-encryption-cli";
+    maintainers = with maintainers; [ anthonyroussel ];
+  };
+}
diff --git a/pkgs/tools/admin/aws-encryption-sdk-cli/default.nix b/pkgs/tools/admin/aws-encryption-sdk-cli/default.nix
deleted file mode 100644
index 5fab6fe34ea4..000000000000
--- a/pkgs/tools/admin/aws-encryption-sdk-cli/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{ lib
-, python3
-, fetchPypi
-, nix-update-script
-, testers
-, aws-encryption-sdk-cli
-}:
-
-let
-  localPython = python3.override {
-    self = localPython;
-    packageOverrides = final: prev: {
-      urllib3 = prev.urllib3.overridePythonAttrs (prev: rec {
-        pyproject = true;
-        version = "1.26.18";
-        nativeBuildInputs = with final; [ setuptools ];
-        src = prev.src.override {
-          inherit version;
-          hash = "sha256-+OzBu6VmdBNFfFKauVW/jGe0XbeZ0VkGYmFxnjKFgKA=";
-        };
-      });
-    };
-  };
-in
-
-localPython.pkgs.buildPythonApplication rec {
-  pname = "aws-encryption-sdk-cli";
-  version = "4.2.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-gORrscY+Bgmz2FrKdSBd56jP0yuEklytMeA3wr8tTZU=";
-  };
-
-  build-system = with localPython.pkgs; [
-    setuptools
-  ];
-
-  dependencies = with localPython.pkgs; [
-    attrs
-    aws-encryption-sdk
-    base64io
-    urllib3
-    setuptools # for pkg_resources
-  ];
-
-  doCheck = true;
-
-  nativeCheckInputs = with localPython.pkgs; [
-    mock
-    pytest-mock
-    pytest7CheckHook
-  ];
-
-  disabledTestPaths = [
-    # requires networking
-    "test/integration"
-  ];
-
-  # Upstream did not adapt to pytest 8 yet.
-  pytestFlagsArray = [ "-W" "ignore::pytest.PytestRemovedIn8Warning" ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = aws-encryption-sdk-cli;
-      command = "aws-encryption-cli --version";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://aws-encryption-sdk-cli.readthedocs.io/";
-    changelog = "https://github.com/aws/aws-encryption-sdk-cli/blob/v${version}/CHANGELOG.rst";
-    description = "CLI wrapper around aws-encryption-sdk-python";
-    license = licenses.asl20;
-    mainProgram = "aws-encryption-cli";
-    maintainers = with maintainers; [ anthonyroussel ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 64bac28c6214..83b8a00fe531 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3167,8 +3167,6 @@ with pkgs;
 
   aliyun-cli = callPackage ../tools/admin/aliyun-cli { };
 
-  aws-encryption-sdk-cli = callPackage ../tools/admin/aws-encryption-sdk-cli { };
-
   aws-iam-authenticator = callPackage ../tools/security/aws-iam-authenticator { };
 
   awscli = callPackage ../tools/admin/awscli { };
