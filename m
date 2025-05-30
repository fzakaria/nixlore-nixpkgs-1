From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] python3Packages.pyfftw: reinit at 0.15.0
Date: Fri, 30 May 2025 21:30:09 +0000
Message-ID: <412482.patch.492e057d315d@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/492e057d315dcc2bc20d8c955996896c054766e2
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyfftw/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 -
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 55 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/pyfftw/default.nix

diff --git a/pkgs/development/python-modules/pyfftw/default.nix b/pkgs/development/python-modules/pyfftw/default.nix
new file mode 100644
index 000000000000..039c5832ce1e
--- /dev/null
+++ b/pkgs/development/python-modules/pyfftw/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pythonOlder,
+
+  fftw,
+  fftwFloat,
+  fftwLongDouble,
+  cython,
+
+  numpy,
+}:
+
+buildPythonPackage rec {
+  pname = "pyfftw";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-j9aar9n1e1Pr8NC+lDMsj2U0nFw88lX/XYQ2GdYoshw=";
+  };
+
+  disabled = pythonOlder "3.9";
+
+  build-system = [ setuptools ];
+
+  buildInputs = [
+    fftw
+    fftwFloat
+    fftwLongDouble
+    cython
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  pythonImportsCheck = [ "pyfftw" ];
+
+  meta = with lib; {
+    description = "Pythonic wrapper around FFTW 3, the speedy FFT library";
+    homepage = "https://github.com/pyFFTW/pyFFTW";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ae174ee65244..5d80797e2641 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -545,7 +545,6 @@ mapAliases ({
   PyChromecast = pychromecast; # added 2023-02-19
   pycryptodome-test-vectors = throw "pycryptodome-test-vectors has been removed because it is an internal package to pycryptodome"; # added 2022-05-28
   pyfantom = throw "pyfantom has been removed because it does not work with python3 and has not been updated for 12 years"; # added 2025-03-25
-  pyfftw = throw "pyfftw has been removed because it is unmaintained and broken."; # Added 2024-06-17
   pyflunearyou = pyoutbreaksnearme; # added 2023-02-11
   pyialarmxr = pyialarmxr-homeassistant; # added 2022-06-07
   pyialarmxr-homeassistant = throw "The package was removed together with the component support in home-assistant 2022.7.0"; # added 2022-07-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a95a42ca9a9..88f2ec7df597 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12401,6 +12401,8 @@ self: super: with self; {
 
   pyfdt = callPackage ../development/python-modules/pyfdt { };
 
+  pyfftw = callPackage ../development/python-modules/pyfftw { };
+
   pyfibaro = callPackage ../development/python-modules/pyfibaro { };
 
   pyfido = callPackage ../development/python-modules/pyfido { };
