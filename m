From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.rrdtool: init at 0.1.16
Date: Mon, 17 Feb 2025 22:44:15 +0000
Message-ID: <382964.patch.8fd0050daa85@nixpkgs.nixlore.dev>
In-Reply-To: <382964@nixpkgs.nixlore.dev>
References: <382964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382964/commits/8fd0050daa854c59b63111b27c7087c7051872fa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rrdtool/default.nix        | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/rrdtool/default.nix

diff --git a/pkgs/development/python-modules/rrdtool/default.nix b/pkgs/development/python-modules/rrdtool/default.nix
new file mode 100644
index 000000000000..73f8d46e6631
--- /dev/null
+++ b/pkgs/development/python-modules/rrdtool/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  pkgs,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "rrdtool";
+  version = "0.1.16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "commx";
+    repo = "python-rrdtool";
+    tag = "v${version}";
+    hash = "sha256-xBMyY2/lY16H7D0JX5BhgHV5afDKKDObPJnynZ4iZdI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  buildInputs = [
+    pkgs.rrdtool
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=implicit-function-declaration"
+    "-Wno-error=incompatible-pointer-types"
+  ];
+
+  pythonImportsCheck = [ "rrdtool" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Python bindings for rrdtool";
+    homepage = "https://github.com/commx/python-rrdtool";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7543f3ec1f8c..b3ea873cd08d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15791,6 +15791,8 @@ self: super: with self; {
 
   rq = callPackage ../development/python-modules/rq { };
 
+  rrdtool = callPackage ../development/python-modules/rrdtool { };
+
   rsa = callPackage ../development/python-modules/rsa { };
 
   rsskey = callPackage ../development/python-modules/rsskey { };
