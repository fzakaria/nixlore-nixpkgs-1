From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pycnite: init at 2023.10.11
Date: Thu, 07 Dec 2023 23:16:30 +0000
Message-ID: <272787.patch.34b65ca17c0a@nixpkgs.nixlore.dev>
In-Reply-To: <272787@nixpkgs.nixlore.dev>
References: <272787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272787/commits/34b65ca17c0a1f9d93b99d5e7bc1523494e4d460
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycnite/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycnite/default.nix

diff --git a/pkgs/development/python-modules/pycnite/default.nix b/pkgs/development/python-modules/pycnite/default.nix
new file mode 100644
index 000000000000..76d2eb6ad301
--- /dev/null
+++ b/pkgs/development/python-modules/pycnite/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "pycnite";
+  version = "2023.10.11";
+  pyproject = true;
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-rYYWmCvuzDnyCQmZqo/gsESx9nM+w5SEy14JALPIiqE=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  meta = {
+    homepage = "https://github.com/google/pycnite";
+    description = "A collection of utilities for working with compiled Python bytecode";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ jfvillablanca ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ace4959843c..0ffe88d56707 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9290,6 +9290,8 @@ self: super: with self; {
 
   pycketcasts = callPackage ../development/python-modules/pycketcasts { };
 
+  pycnite = callPackage ../development/python-modules/pycnite { };
+
   pycomposefile = callPackage ../development/python-modules/pycomposefile { };
   pycontrol4 = callPackage ../development/python-modules/pycontrol4 { };
 
