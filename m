From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.quil: init at 0.6.6
Date: Sun, 11 Feb 2024 02:55:57 +0000
Message-ID: <287920.patch.22c6e62ba53d@nixpkgs.nixlore.dev>
In-Reply-To: <287920@nixpkgs.nixlore.dev>
References: <287920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287920/commits/22c6e62ba53d9c20027d4ae8e228472f346ff9a4
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/quil/default.nix           | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/quil/default.nix

diff --git a/pkgs/development/python-modules/quil/default.nix b/pkgs/development/python-modules/quil/default.nix
new file mode 100644
index 000000000000..1dbbde79f293
--- /dev/null
+++ b/pkgs/development/python-modules/quil/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, cargo
+, rustPlatform
+, rustc
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "quil";
+  version = "0.6.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-esmYYSKxomOUAAgXOkPs16XnlfELD7l9ftu04Wi4wHk=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-N2022n6i/E/0e+rJ6V1J3eavDYtOaESErXIlOizTnJI=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  pythonImportsCheck = [ "quil" ];
+
+  meta = with lib; {
+    description = "A Python package for building and parsing Quil programs";
+    homepage = "https://pypi.org/project/quil/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ocfox ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62499c72835b..b01ce0112c2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12416,6 +12416,7 @@ self: super: with self; {
 
   queuelib = callPackage ../development/python-modules/queuelib { };
 
+  quil = callPackage ../development/python-modules/quil { };
   qutip = callPackage ../development/python-modules/qutip { };
 
   qmk-dotty-dict = callPackage ../development/python-modules/qmk-dotty-dict { };
