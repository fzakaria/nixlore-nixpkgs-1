From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pc-ble-driver-py: drop
Date: Sat, 05 Oct 2024 01:24:20 +0000
Message-ID: <346561.patch.479566b5ddfd@nixpkgs.nixlore.dev>
In-Reply-To: <346561@nixpkgs.nixlore.dev>
References: <346561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346561/commits/479566b5ddfd3ce25bbc5d6a23a3d0ec5b6a4092
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pc-ble-driver-py/default.nix              | 64 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 66 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pc-ble-driver-py/default.nix

diff --git a/pkgs/development/python-modules/pc-ble-driver-py/default.nix b/pkgs/development/python-modules/pc-ble-driver-py/default.nix
deleted file mode 100644
index 7e56799e9e29..000000000000
--- a/pkgs/development/python-modules/pc-ble-driver-py/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  boost,
-  buildPythonPackage,
-  cmake,
-  cryptography,
-  fetchFromGitHub,
-  git,
-  pc-ble-driver,
-  pythonOlder,
-  scikit-build,
-  setuptools,
-  swig,
-  wrapt,
-}:
-
-buildPythonPackage rec {
-  pname = "pc-ble-driver-py";
-  version = "0.17.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "NordicSemiconductor";
-    repo = "pc-ble-driver-py";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-brC33ar2Jq3R2xdrklvVsQKf6pcnKwD25PO4TIvXgTg=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    swig
-    git
-    setuptools
-    scikit-build
-  ];
-
-  buildInputs = [
-    boost
-    pc-ble-driver
-  ];
-
-  propagatedBuildInputs = [
-    cryptography
-    wrapt
-  ];
-
-  dontUseCmakeConfigure = true;
-
-  # doCheck tries to write to the global python directory to install things
-  doCheck = false;
-
-  pythonImportsCheck = [ "pc_ble_driver_py" ];
-
-  meta = with lib; {
-    description = "Bluetooth Low Energy nRF5 SoftDevice serialization";
-    homepage = "https://github.com/NordicSemiconductor/pc-ble-driver-py";
-    changelog = "https://github.com/NordicSemiconductor/pc-ble-driver-py/releases/tag/v${version}";
-    license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ gebner ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9ee37c81127a..d430767d3fb3 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -383,6 +383,7 @@ mapAliases ({
   pathlib = throw "pathlib was removed as it has been integrated in python standard library in version 3.4"; # added 2024-05-13
   pathpy = path; # added 2022-04-12
   pcbnew-transition = pcbnewtransition; # added 2024-03-21
+  pc-ble-driver-py = throw "pc-ble-driver-py has been removed because the upstream repository was archived in 2024"; # Added 2024-10-04
   pdfposter = throw "pdfposter was promoted to a top-level attribute"; # Added 2023-06-29
   pdfminer = pdfminer-six; # added 2022-05-25
   pep257 = pydocstyle; # added 2022-04-12
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78749813f9fe..c50b207acc27 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9746,8 +9746,6 @@ self: super: with self; {
 
   pbxproj = callPackage ../development/python-modules/pbxproj { };
 
-  pc-ble-driver-py = callPackage ../development/python-modules/pc-ble-driver-py { };
-
   pcapy-ng = callPackage ../development/python-modules/pcapy-ng {
     inherit (pkgs) libpcap; # Avoid confusion with python package of the same name
   };
