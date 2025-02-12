From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.slip10: init at 1.0.1
Date: Wed, 12 Feb 2025 15:15:44 +0000
Message-ID: <381481.patch.68ed22f8e15a@nixpkgs.nixlore.dev>
In-Reply-To: <381481@nixpkgs.nixlore.dev>
References: <381481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381481/commits/68ed22f8e15a0fbf9b63e29733f12bbab33e7218
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slip10/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/slip10/default.nix

diff --git a/pkgs/development/python-modules/slip10/default.nix b/pkgs/development/python-modules/slip10/default.nix
new file mode 100644
index 000000000000..57478107a20d
--- /dev/null
+++ b/pkgs/development/python-modules/slip10/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  base58,
+  cryptography,
+  ecdsa,
+}:
+
+buildPythonPackage rec {
+  pname = "slip10";
+  version = "1.0.1";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ArNQrlV7WReRQosXVR+V16xX6SEfN969yBTJC0oSOlQ=";
+  };
+
+  build-system = [ poetry-core ];
+
+  propagatedBuildInputs = [
+    base58
+    cryptography
+    ecdsa
+  ];
+
+  pythonImportsCheck = [ "slip10" ];
+
+  meta = with lib; {
+    description = "Minimalistic implementation of SLIP109";
+    homepage = "https://github.com/trezor/python-slip10";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [
+      prusnak
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad9734cfcfd0..afbfb0900cc3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15114,6 +15114,8 @@ self: super: with self; {
 
   slicerator = callPackage ../development/python-modules/slicerator { };
 
+  slip10 = callPackage ../development/python-modules/slip10 { };
+
   slither-analyzer = callPackage ../development/python-modules/slither-analyzer { };
 
   slimit = callPackage ../development/python-modules/slimit { };
