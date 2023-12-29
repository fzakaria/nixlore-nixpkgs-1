From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.charachorderpy: init at 0.6.0
Date: Fri, 29 Dec 2023 16:14:33 +0000
Message-ID: <277566.patch.26931e48fafa@nixpkgs.nixlore.dev>
In-Reply-To: <277566@nixpkgs.nixlore.dev>
References: <277566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277566/commits/26931e48fafa94b47a982d0d6eb71f2834ad4a08
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/charachorderpy/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/charachorderpy/default.nix

diff --git a/pkgs/development/python-modules/charachorderpy/default.nix b/pkgs/development/python-modules/charachorderpy/default.nix
new file mode 100644
index 000000000000..4347b6c89993
--- /dev/null
+++ b/pkgs/development/python-modules/charachorderpy/default.nix
@@ -0,0 +1,42 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  inquirer,
+  pyserial,
+  setuptools,
+}:
+
+let
+  version = "0.6.0";
+in
+buildPythonPackage {
+  pname = "charachorder.py";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CharaChorder";
+    repo = "charachorder.py";
+    tag = "v${version}";
+    hash = "sha256-IQ7mNhiBFGUK05W8fYsuIwDK/uBjvV1RUgQgXgCDas0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    inquirer
+    pyserial
+  ];
+
+  pythonImportsCheck = [ "charachorder" ];
+
+  meta = {
+    description = "Wrapper for CharaChorder's Serial API written in Python";
+    downloadPage = "https://pypi.org/project/charachorder.py/#files";
+    homepage = "https://github.com/CharaChorder/charachorder.py";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ getpsyched ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 723d914de3bb..e017f1159701 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2430,6 +2430,8 @@ self: super: with self; {
 
   channels-redis = callPackage ../development/python-modules/channels-redis { };
 
+  charachorderpy = callPackage ../development/python-modules/charachorderpy { };
+
   character-encoding-utils = callPackage ../development/python-modules/character-encoding-utils { };
 
   characteristic = callPackage ../development/python-modules/characteristic { };
