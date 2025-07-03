From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.apswutils: init at 0.1.0
Date: Thu, 03 Jul 2025 10:07:46 +0000
Message-ID: <422035.patch.4d3efefaed74@nixpkgs.nixlore.dev>
In-Reply-To: <422035@nixpkgs.nixlore.dev>
References: <422035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422035/commits/4d3efefaed74f78c56edfc9ef566681eceafe473
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apswutils/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/apswutils/default.nix

diff --git a/pkgs/development/python-modules/apswutils/default.nix b/pkgs/development/python-modules/apswutils/default.nix
new file mode 100644
index 000000000000..ecc8f8cdc035
--- /dev/null
+++ b/pkgs/development/python-modules/apswutils/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  nix-update-script,
+
+  fastcore,
+  apsw,
+}:
+
+buildPythonPackage rec {
+  pname = "apswutils";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AnswerDotAI";
+    repo = "apswutils";
+    rev = version;
+    hash = "sha256-zJTUUIKK4B+RsMwl7odlLMBcRUGdeEa/ruu57S080+w=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    fastcore
+    apsw
+  ];
+
+  pythonImportsCheck = [
+    "apswutils"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A fork of sqlite-minutils for apsw";
+    homepage = "https://github.com/AnswerDotAI/apswutils";
+    changelog = "https://github.com/AnswerDotAI/apswutils/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ x123 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 324afdf61bbe..be7335989d54 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -815,6 +815,8 @@ self: super: with self; {
 
   apsw = callPackage ../development/python-modules/apsw { };
 
+  apswutils = callPackage ../development/python-modules/apswutils { };
+
   apsystems-ez1 = callPackage ../development/python-modules/apsystems-ez1 { };
 
   apt-repo = callPackage ../development/python-modules/apt-repo { };
