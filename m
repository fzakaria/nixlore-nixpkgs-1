From: "VictorGamerLOL" <hackandgo3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozjpeg-lossless-optimization: init at 1.1.3
Date: Fri, 17 May 2024 18:48:27 +0000
Message-ID: <312503.patch.546b32cd3f94@nixpkgs.nixlore.dev>
In-Reply-To: <312503@nixpkgs.nixlore.dev>
References: <312503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312503/commits/546b32cd3f94079da20b85cb025f050f5512cb0f
X-GitHub-Login: varappdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mozjpeg-lossless-optimization/default.nix | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix

diff --git a/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix b/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix
new file mode 100644
index 000000000000..1143aced7d22
--- /dev/null
+++ b/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  cffi,
+  cmake,
+  fetchPypi,
+  nasm,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "mozjpeg-lossless-optimization";
+  version = "1.1.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "725d98772e943fca18b0801cb94e645c477ff52e56ad0b27bddb76ddf091ca3e";
+  };
+
+  dontConfigure = true; # cmake gets ran for some reason
+
+  propagatedBuildInputs = [ cffi ];
+
+  nativeBuildInputs = [
+    cmake
+    nasm
+  ];
+
+  # note: mozjpeg gets statically linked
+
+  doCheck = false; # the tests use nox which isn't supported by nix yet. The checkInputs if a test is to be added are black, flake8, nox, and pytest
+
+  pythonImportsCheck = [ "mozjpeg_lossless_optimization" ];
+
+  meta = with lib; {
+    description = "Optimize JPEGs losslessly using MozJPEG";
+    homepage = "https://github.com/wanadev/mozjpeg-lossless-optimization";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 455b2ddbff3b..e0b049af0072 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7699,6 +7699,8 @@ self: super: with self; {
 
   mox3 = callPackage ../development/python-modules/mox3 { };
 
+  mozjpeg-lossless-optimization = callPackage ../development/python-modules/mozjpeg-lossless-optimization {};
+
   mpd2 = callPackage ../development/python-modules/mpd2 { };
 
   mpegdash = callPackage ../development/python-modules/mpegdash { };
