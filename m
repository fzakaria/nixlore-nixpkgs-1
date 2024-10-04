From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] awsebcli: move to by-name
Date: Fri, 04 Oct 2024 21:20:31 +0000
Message-ID: <346521.patch.4f3042a038ea@nixpkgs.nixlore.dev>
In-Reply-To: <346521@nixpkgs.nixlore.dev>
References: <346521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346521/commits/4f3042a038ea64b4627a5a46e16d427099a1471c
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awsebcli/package.nix          | 95 +++++++++++++++++++
 .../tools/virtualization/awsebcli/default.nix | 95 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 95 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/aw/awsebcli/package.nix
 delete mode 100644 pkgs/tools/virtualization/awsebcli/default.nix

diff --git a/pkgs/by-name/aw/awsebcli/package.nix b/pkgs/by-name/aw/awsebcli/package.nix
new file mode 100644
index 000000000000..d4b1bb1b7727
--- /dev/null
+++ b/pkgs/by-name/aw/awsebcli/package.nix
@@ -0,0 +1,95 @@
+{ lib, python3, fetchFromGitHub, git }:
+
+let
+  changeVersion = overrideFunc: version: hash: overrideFunc (oldAttrs: rec {
+    inherit version;
+    src = oldAttrs.src.override {
+      inherit version hash;
+    };
+  });
+
+  localPython = python3.override {
+    self = localPython;
+    packageOverrides = self: super: {
+      cement =
+        changeVersion super.cement.overridePythonAttrs "2.10.14"
+          "sha256-NC4n21SmYW3RiS7QuzWXoifO4z3C2FVgQm3xf8qQcFg=";
+    };
+  };
+
+in
+
+localPython.pkgs.buildPythonApplication rec {
+  pname = "awsebcli";
+  version = "3.21";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "aws-elastic-beanstalk-cli";
+    rev = "refs/tags/${version}";
+    hash = "sha256-VU8bXvS4m4eIamjlgGmHE2qwDXWAXvWTa0QHomXR5ZE=";
+  };
+
+  postPatch = ''
+    # https://github.com/aws/aws-elastic-beanstalk-cli/pull/469
+    substituteInPlace setup.py --replace-fail "scripts=['bin/eb']," ""
+  '';
+
+  propagatedBuildInputs = with localPython.pkgs; [
+    blessed
+    botocore
+    cement
+    colorama
+    pathspec
+    pyyaml
+    future
+    requests
+    semantic-version
+    setuptools
+    tabulate
+    termcolor
+    websocket-client
+  ];
+
+  pythonRelaxDeps = [
+    "botocore"
+    "colorama"
+    "pathspec"
+    "PyYAML"
+    "six"
+    "termcolor"
+  ];
+
+  nativeCheckInputs = with localPython.pkgs; [
+    pytestCheckHook
+    pytest-socket
+    mock
+    git
+  ];
+
+  pytestFlagsArray = [
+    "tests/unit"
+  ];
+
+  disabledTests = [
+    # Needs docker installed to run.
+    "test_local_run"
+    "test_local_run__with_arguments"
+
+    # Needs access to the user's ~/.ssh directory.
+    "test_generate_and_upload_keypair__exit_code_0"
+    "test_generate_and_upload_keypair__exit_code_1"
+    "test_generate_and_upload_keypair__exit_code_is_other_than_1_and_0"
+    "test_generate_and_upload_keypair__ssh_keygen_not_present"
+  ];
+
+  meta = with lib; {
+    homepage = "https://aws.amazon.com/elasticbeanstalk/";
+    description = "Command line interface for Elastic Beanstalk";
+    changelog = "https://github.com/aws/aws-elastic-beanstalk-cli/blob/${version}/CHANGES.rst";
+    maintainers = with maintainers; [ kirillrdy ];
+    license = licenses.asl20;
+    mainProgram = "eb";
+  };
+}
diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
deleted file mode 100644
index d4b1bb1b7727..000000000000
--- a/pkgs/tools/virtualization/awsebcli/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{ lib, python3, fetchFromGitHub, git }:
-
-let
-  changeVersion = overrideFunc: version: hash: overrideFunc (oldAttrs: rec {
-    inherit version;
-    src = oldAttrs.src.override {
-      inherit version hash;
-    };
-  });
-
-  localPython = python3.override {
-    self = localPython;
-    packageOverrides = self: super: {
-      cement =
-        changeVersion super.cement.overridePythonAttrs "2.10.14"
-          "sha256-NC4n21SmYW3RiS7QuzWXoifO4z3C2FVgQm3xf8qQcFg=";
-    };
-  };
-
-in
-
-localPython.pkgs.buildPythonApplication rec {
-  pname = "awsebcli";
-  version = "3.21";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "aws";
-    repo = "aws-elastic-beanstalk-cli";
-    rev = "refs/tags/${version}";
-    hash = "sha256-VU8bXvS4m4eIamjlgGmHE2qwDXWAXvWTa0QHomXR5ZE=";
-  };
-
-  postPatch = ''
-    # https://github.com/aws/aws-elastic-beanstalk-cli/pull/469
-    substituteInPlace setup.py --replace-fail "scripts=['bin/eb']," ""
-  '';
-
-  propagatedBuildInputs = with localPython.pkgs; [
-    blessed
-    botocore
-    cement
-    colorama
-    pathspec
-    pyyaml
-    future
-    requests
-    semantic-version
-    setuptools
-    tabulate
-    termcolor
-    websocket-client
-  ];
-
-  pythonRelaxDeps = [
-    "botocore"
-    "colorama"
-    "pathspec"
-    "PyYAML"
-    "six"
-    "termcolor"
-  ];
-
-  nativeCheckInputs = with localPython.pkgs; [
-    pytestCheckHook
-    pytest-socket
-    mock
-    git
-  ];
-
-  pytestFlagsArray = [
-    "tests/unit"
-  ];
-
-  disabledTests = [
-    # Needs docker installed to run.
-    "test_local_run"
-    "test_local_run__with_arguments"
-
-    # Needs access to the user's ~/.ssh directory.
-    "test_generate_and_upload_keypair__exit_code_0"
-    "test_generate_and_upload_keypair__exit_code_1"
-    "test_generate_and_upload_keypair__exit_code_is_other_than_1_and_0"
-    "test_generate_and_upload_keypair__ssh_keygen_not_present"
-  ];
-
-  meta = with lib; {
-    homepage = "https://aws.amazon.com/elasticbeanstalk/";
-    description = "Command line interface for Elastic Beanstalk";
-    changelog = "https://github.com/aws/aws-elastic-beanstalk-cli/blob/${version}/CHANGES.rst";
-    maintainers = with maintainers; [ kirillrdy ];
-    license = licenses.asl20;
-    mainProgram = "eb";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eef9ab339bd0..be7c3703d56e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3151,8 +3151,6 @@ with pkgs;
 
   okta-aws-cli = callPackage ../tools/admin/okta-aws-cli { };
 
-  awsebcli = callPackage ../tools/virtualization/awsebcli { };
-
   awslimitchecker = callPackage ../tools/admin/awslimitchecker { };
 
   awslogs = callPackage ../tools/admin/awslogs { };
