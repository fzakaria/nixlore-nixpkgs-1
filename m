From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] electron-cash: use pyproject = true
Date: Tue, 24 Jun 2025 22:29:04 +0000
Message-ID: <419708.patch.0ccdb32d4f63@nixpkgs.nixlore.dev>
In-Reply-To: <419708@nixpkgs.nixlore.dev>
References: <419708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419708/commits/0ccdb32d4f63c8114237a627b16c109966b8086c
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/electron-cash/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/electron-cash/package.nix b/pkgs/by-name/el/electron-cash/package.nix
index 687582778618..b8c8b6b05fb7 100644
--- a/pkgs/by-name/el/electron-cash/package.nix
+++ b/pkgs/by-name/el/electron-cash/package.nix
@@ -10,6 +10,7 @@
 python3Packages.buildPythonApplication rec {
   pname = "electron-cash";
   version = "4.4.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Electron-Cash";
@@ -20,9 +21,10 @@ python3Packages.buildPythonApplication rec {
 
   build-system = with python3Packages; [
     cython
+    setuptools
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     # requirements
     pyaes
     ecdsa
@@ -60,7 +62,7 @@ python3Packages.buildPythonApplication rec {
 
   buildInputs = [ ] ++ lib.optional stdenv.hostPlatform.isLinux qt5.qtwayland;
 
-  # If secp256k1 wasn't added to the library path, the following warning is given:
+  # 1. If secp256k1 wasn't added to the library path, the following warning is given:
   #
   #   Electron Cash was unable to find the secp256k1 library on this system.
   #   Elliptic curve cryptography operations will be performed in slow
@@ -70,11 +72,17 @@ python3Packages.buildPythonApplication rec {
   # `libsecp256k1.so.5`. The only breaking change is the removal of two
   # functions which seem not used by electron-cash.
   # See: <https://github.com/Electron-Cash/Electron-Cash/issues/3009>
+  #
+  # 2. The code should be compatible with python-dateutil 2.10 which is the
+  # version we have in nixpkgs. Changelog:
+  # <https://dateutil.readthedocs.io/en/latest/changelog.html#version-2-9-0-post0-2024-03-01>
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "(share_dir" '("share"'
     substituteInPlace electroncash/secp256k1.py \
       --replace-fail "libsecp256k1.so.0" "${secp256k1}/lib/libsecp256k1.so.5"
+    substituteInPlace contrib/requirements/requirements.txt \
+      --replace-fail "python-dateutil<2.9" "python-dateutil<2.10"
   '';
 
   preFixup = ''
