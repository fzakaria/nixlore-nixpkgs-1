From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.ethtool: fix tests
Date: Tue, 23 Jul 2024 14:44:27 +0000
Message-ID: <329424.patch.026dd53d499f@nixpkgs.nixlore.dev>
In-Reply-To: <329424@nixpkgs.nixlore.dev>
References: <329424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329424/commits/026dd53d499fcfd078ef2255d9c7b615512bc4f9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ethtool/default.nix        | 32 ++++++++++++++++---
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ethtool/default.nix b/pkgs/development/python-modules/ethtool/default.nix
index 2b64672a264d..497e6cc88851 100644
--- a/pkgs/development/python-modules/ethtool/default.nix
+++ b/pkgs/development/python-modules/ethtool/default.nix
@@ -2,32 +2,54 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
+  setuptools,
   pkg-config,
   libnl,
   nettools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "ethtool";
   version = "0.15";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fedora-python";
     repo = "python-ethtool";
-    rev = "v${version}";
-    sha256 = "0arkcfq64a4fl88vjjsx4gd3mhcpa7mpq6sblpkgs4k4m9mccz6i";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-0XzGaqpkEv3mpUsbfOtRl8E62iNdS7kRoo4oYrBjMys=";
   };
 
+  patches = [
+    # https://github.com/fedora-python/python-ethtool/pull/60
+    (fetchpatch2 {
+      url = "https://github.com/fedora-python/python-ethtool/commit/f82dd763bd50affda993b9afe3b141069a1a7466.patch";
+      hash = "sha256-mtI7XsoyM43s2DFQdsBNpB8jJff7ZyO2J6SHodBrdrI=";
+    })
+  ];
+
   postPatch = ''
-    substituteInPlace tests/parse_ifconfig.py --replace "Popen('ifconfig'," "Popen('${nettools}/bin/ifconfig',"
+    substituteInPlace tests/parse_ifconfig.py \
+      --replace-fail "Popen('ifconfig'," "Popen('${lib.getExe' nettools "ifconfig"}',"
   '';
 
-  buildInputs = [ libnl ];
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libnl ];
+
   pythonImportsCheck = [ "ethtool" ];
 
+  nativeCheckInputs = [
+    nettools
+    pytestCheckHook
+  ];
+
   meta = with lib; {
+    changelog = "https://github.com/fedora-python/python-ethtool/blob/${src.rev}/CHANGES.rst";
     description = "Python bindings for the ethtool kernel interface";
     homepage = "https://github.com/fedora-python/python-ethtool";
     license = licenses.gpl2Plus;
