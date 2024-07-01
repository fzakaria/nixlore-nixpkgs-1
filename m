From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dohq-artifactory: init at 0.10.0
Date: Mon, 01 Jul 2024 17:04:38 +0000
Message-ID: <323846.patch.fbc274ec8097@nixpkgs.nixlore.dev>
In-Reply-To: <323846@nixpkgs.nixlore.dev>
References: <323846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323846/commits/fbc274ec809716cae5fa9b50c919ff5b17473d58
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <me@aleksana.moe>
Co-authored-by: natsukium <tomoya.otabi@gmail.com>
---
 .../dohq-artifactory/default.nix              | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/dohq-artifactory/default.nix

diff --git a/pkgs/development/python-modules/dohq-artifactory/default.nix b/pkgs/development/python-modules/dohq-artifactory/default.nix
new file mode 100644
index 000000000000..839bfd2f38f3
--- /dev/null
+++ b/pkgs/development/python-modules/dohq-artifactory/default.nix
@@ -0,0 +1,57 @@
+{
+  lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonAtLeast
+, setuptools
+, requests
+, python-dateutil
+, pyjwt
+, pytestCheckHook
+, responses
+, nix-update-script
+}:
+
+buildPythonPackage rec {
+  pname = "dohq-artifactory";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "devopshq";
+    repo = "artifactory";
+    rev = version;
+    hash = "sha256-gccVwshGBgbhTSX4o0vANIRct1isqDj+gWeZZxExj9Q=";
+  };
+
+  # https://github.com/devopshq/artifactory/issues/430
+  disabled = pythonAtLeast "3.12";
+
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    python-dateutil
+    pyjwt
+  ];
+
+  pythonImportsCheck = [ "artifactory" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    responses
+  ];
+
+  pytestFlagsArray = [ "tests/unit" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Python interface library for JFrog Artifactory";
+    homepage = "https://devopshq.github.io/artifactory/";
+    changelog = "https://github.com/devopshq/artifactory/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ h7x4 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff5188e5e649..7a9766f579a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3545,6 +3545,8 @@ self: super: with self; {
 
   dogtail = callPackage ../development/python-modules/dogtail { };
 
+  dohq-artifactory = callPackage ../development/python-modules/dohq-artifactory { };
+
   doit = callPackage ../development/python-modules/doit { };
 
   doit-py = callPackage ../development/python-modules/doit-py { };
