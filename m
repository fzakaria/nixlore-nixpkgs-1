From: "Filipe da Silva Santos" <filipessantos@academico.ufs.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mozjpeg-lossless-optimization: init at 1.1.3
Date: Wed, 20 Mar 2024 00:09:09 +0000
Message-ID: <297297.patch.07f46d0e7d0c@nixpkgs.nixlore.dev>
In-Reply-To: <297297@nixpkgs.nixlore.dev>
References: <297297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297297/commits/07f46d0e7d0ca3336a5b8b275adcbe2aeafe4da9
X-GitHub-Login: nueidris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mozjpeg-lossless-optimization/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix

diff --git a/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix b/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix
new file mode 100644
index 000000000000..c2ae38f31710
--- /dev/null
+++ b/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, cffi
+, cmake
+, fetchPypi
+, nasm
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "mozjpeg-lossless-optimization";
+  version = "1.1.3";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "725d98772e943fca18b0801cb94e645c477ff52e56ad0b27bddb76ddf091ca3e";
+  };
+
+  dependencies = [ cffi ];
+  nativeBuildInputs = [ cmake nasm ];
+  dontUseCmakeConfigure = true;
+
+  pythonImportsCheck = [ "mozjpeg_lossless_optimization" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/wanadev/${pname}/releases/tag/v${version}";
+    description = "Python library to optimize JPEGs losslessly using MozJPEG";
+    homepage = "https://github.com/wanadev/${pname}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ nueidris ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a37a8282e82..2bf67532ebe1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7487,6 +7487,8 @@ self: super: with self; {
 
   mox3 = callPackage ../development/python-modules/mox3 { };
 
+  mozjpeg-lossless-optimization = callPackage ../development/python-modules/mozjpeg-lossless-optimization { };
+
   mpd2 = callPackage ../development/python-modules/mpd2 { };
 
   mpi4py = callPackage ../development/python-modules/mpi4py { };
