From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.seabreeze: 2.6.0 -> 2.9.2
Date: Sat, 17 Aug 2024 21:45:53 +0000
Message-ID: <335470.patch.8a8498381446@nixpkgs.nixlore.dev>
In-Reply-To: <335470@nixpkgs.nixlore.dev>
References: <335470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335470/commits/8a84983814466a9f1f13d509fc58441a70c2e1af
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/seabreeze/default.nix      | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/seabreeze/default.nix b/pkgs/development/python-modules/seabreeze/default.nix
index fe084d9b820e..7bb81e8006eb 100644
--- a/pkgs/development/python-modules/seabreeze/default.nix
+++ b/pkgs/development/python-modules/seabreeze/default.nix
@@ -12,6 +12,7 @@
 
   # dependneices
   numpy,
+  libusb-compat-0_1,
 
   # optional-dependenices
   pyusb,
@@ -29,17 +30,26 @@
 
 buildPythonPackage rec {
   pname = "seabreeze";
-  version = "2.6.0";
+  version = "2.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ap--";
     repo = "python-seabreeze";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Ead9G4i8/mFwPqL2PGsndtmX93Njld3nvTTr6ROJTac=";
+    hash = "sha256-NzZ+ZRfJ97Ufp6hmqN6ziBFfdvJXpmWwh9A66od/8Hc=";
     leaveDotGit = true;
   };
 
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    # pkgconfig cant find libusb, doing it manually
+    substituteInPlace setup.py \
+      --replace-fail 'pkgconfig.parse("libusb")' \
+        "{'include_dirs': ['${libusb-compat-0_1}/include'], 'library_dirs': ['${libusb-compat-0_1}/lib'], 'libraries': ['usb']}"
+  '';
+
   nativeBuildInputs = [
     cython
     git
@@ -48,7 +58,10 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [ numpy ];
+  propagatedBuildInputs = [
+    numpy
+    libusb-compat-0_1
+  ];
 
   passthru.optional-dependencies = {
     pyseabreeze = [ pyusb ];
@@ -66,6 +79,8 @@ buildPythonPackage rec {
     zipp
   ] ++ lib.flatten (lib.attrValues passthru.optional-dependencies);
 
+  disabledTests = [ "TestHardware" ];
+
   setupPyBuildFlags = [ "--without-cseabreeze" ];
 
   meta = with lib; {
