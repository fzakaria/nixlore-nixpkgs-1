From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] termineter: init at 1.0.4
Date: Thu, 04 Apr 2024 13:50:25 +0000
Message-ID: <301552.patch.7a7f69985ab4@nixpkgs.nixlore.dev>
In-Reply-To: <301552@nixpkgs.nixlore.dev>
References: <301552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301552/commits/7a7f69985ab41f8d82717267680866ed25853169
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termineter/package.nix        | 42 +++++++++++++++++++
 .../python-modules/crcelk/default.nix         | 31 ++++++++++++++
 .../python-modules/smoke-zephyr/default.nix   | 31 ++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 4 files changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/te/termineter/package.nix
 create mode 100644 pkgs/development/python-modules/crcelk/default.nix
 create mode 100644 pkgs/development/python-modules/smoke-zephyr/default.nix

diff --git a/pkgs/by-name/te/termineter/package.nix b/pkgs/by-name/te/termineter/package.nix
new file mode 100644
index 000000000000..417fe3508e97
--- /dev/null
+++ b/pkgs/by-name/te/termineter/package.nix
@@ -0,0 +1,42 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "termineter";
+  version = "1.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rsmusllp";
+    repo = "termineter";
+    rev = "v${version}";
+    hash = "sha256-WZG5njKZxlhokRvghphH458e4b3i+ZWCn6zYtBGjvyM=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    crcelk
+    pluginbase
+    pyasn1
+    pyserial
+    smoke-zephyr
+    tabulate
+    termcolor
+  ];
+
+  pythonImportsCheck = [ "termineter" ];
+
+  meta = with lib; {
+    description = "Smart Meter Security Testing Framework";
+    homepage = "https://github.com/rsmusllp/termineter";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
+    mainProgram = "termineter";
+  };
+}
diff --git a/pkgs/development/python-modules/crcelk/default.nix b/pkgs/development/python-modules/crcelk/default.nix
new file mode 100644
index 000000000000..ef436416f5fa
--- /dev/null
+++ b/pkgs/development/python-modules/crcelk/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "crcelk";
+  version = "1.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Dl+WPXDRMxjGf0UFqujDkAWp9qbUC9kmneMituJaIqc=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [ "crcelk" ];
+
+  meta = with lib; {
+    description = "CrcElk is an updated fork of the CrcMoose module for recent versions of Python. It provides a pure Python implementation of the CRC algorithm and allows for variants to easily be defined by providing their parameters such as width, starting polynomial, etc. Python versions 2.6+ and 3.1+ are supported";
+    homepage = "https://pypi.org/project/crcelk/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/smoke-zephyr/default.nix b/pkgs/development/python-modules/smoke-zephyr/default.nix
new file mode 100644
index 000000000000..eebf075dcfba
--- /dev/null
+++ b/pkgs/development/python-modules/smoke-zephyr/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "smoke-zephyr";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-4JBueNYL3OML+7+k+CJuhlL+xzRZwTEP9G/0/aI0aek=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  pythonImportsCheck = [ "smoke_zephyr" ];
+
+  meta = with lib; {
+    description = "This project provides a collection of miscellaneous Python utilities";
+    homepage = "https://pypi.org/project/smoke-zephyr/";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7bdc4b6a42a1..d4c3c7d81abe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2477,6 +2477,8 @@ self: super: with self; {
 
   crccheck = callPackage ../development/python-modules/crccheck { };
 
+  crcelk = callPackage ../development/python-modules/crcelk { };
+
   crcmod = callPackage ../development/python-modules/crcmod { };
 
   credstash = callPackage ../development/python-modules/credstash { };
@@ -13777,6 +13779,8 @@ self: super: with self; {
 
   smmap = callPackage ../development/python-modules/smmap { };
 
+  smoke-zephyr = callPackage ../development/python-modules/smoke-zephyr { };
+
   smpplib = callPackage ../development/python-modules/smpplib { };
 
   smpp-pdu = callPackage ../development/python-modules/smpp.pdu { };
