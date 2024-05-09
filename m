From: =?utf-8?q?J=C3=A9r=C3=B4me_LOYET?= <822436+fatpat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python311Packages.async-cache: 1.1.1
Date: Thu, 09 May 2024 10:45:01 +0000
Message-ID: <310308.patch.5914bdd5a8cc@nixpkgs.nixlore.dev>
In-Reply-To: <310308@nixpkgs.nixlore.dev>
References: <310308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310308/commits/5914bdd5a8cca83d73b6bfb1325b2cdee850b02a
X-GitHub-Login: fatpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/async-cache/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/async-cache/default.nix

diff --git a/pkgs/development/python-modules/async-cache/default.nix b/pkgs/development/python-modules/async-cache/default.nix
new file mode 100644
index 000000000000..9f1c0f0ef87b
--- /dev/null
+++ b/pkgs/development/python-modules/async-cache/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "async-cache";
+  version = "1.1.1";
+
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "async-cache";
+    inherit version;
+    hash = "sha256-gaqczRn7BnhKrzC9XyBD3Aoj/D6Zi5PQwsF9GvmAM5M=";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+#  pytestFlagsArray = [
+#    "src/zope/cachedescriptors/tests.py"
+#  ];
+
+  pythonImportsCheck = [ "cache" ];
+
+  meta = {
+    description = "A caching solution for asyncio";
+    homepage = "https://github.com/iamsinghrajat/async-cache";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jloyet ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5bc4ada81896..b12a7a461c9c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -859,6 +859,8 @@ self: super: with self; {
 
   asyauth = callPackage ../development/python-modules/asyauth { };
 
+  async-cache = callPackage ../development/python-modules/async-cache { };
+
   async-dns = callPackage ../development/python-modules/async-dns { };
 
   async-generator = callPackage ../development/python-modules/async-generator { };
