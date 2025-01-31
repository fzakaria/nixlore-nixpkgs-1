From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pgpy-dtc: init at 0.1.1
Date: Fri, 31 Jan 2025 13:40:55 +0000
Message-ID: <378273.patch.6fa6f314bb65@nixpkgs.nixlore.dev>
In-Reply-To: <378273@nixpkgs.nixlore.dev>
References: <378273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378273/commits/6fa6f314bb652ea2ba9931ab89a63e75b47c1453
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pgpy-dtc/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pgpy-dtc/default.nix

diff --git a/pkgs/development/python-modules/pgpy-dtc/default.nix b/pkgs/development/python-modules/pgpy-dtc/default.nix
new file mode 100644
index 000000000000..f59c3b01c949
--- /dev/null
+++ b/pkgs/development/python-modules/pgpy-dtc/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  pythonOlder,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  pyasn1,
+  cryptography,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pgpy-dtc";
+  version = "0.1.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "DigitalTrustCenter";
+    repo = "PGPy_dtc";
+    tag = version;
+    hash = "sha256-0zv2gtgp/iGDQescaDpng1gqbgjv7iXFvtwEt3YIPy4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyasn1
+    cryptography
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pgpy_dtc" ];
+
+  meta = {
+    homepage = "https://github.com/DigitalTrustCenter/PGPy_dtc";
+    changelog = "https://github.com/DigitalTrustCenter/PGPy_dtc/releases/tag/${src.tag}";
+    description = "Pretty Good Privacy for Python";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ networkexception ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a00e9a101d49..121f532055c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10277,6 +10277,8 @@ self: super: with self; {
 
   pgpy = callPackage ../development/python-modules/pgpy { };
 
+  pgpy-dtc = callPackage ../development/python-modules/pgpy-dtc { };
+
   pgsanity = callPackage ../development/python-modules/pgsanity { };
 
   pgspecial = callPackage ../development/python-modules/pgspecial { };
