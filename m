From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.oscrypto: use --replace-fail
Date: Fri, 04 Jul 2025 14:14:44 +0000
Message-ID: <422428.patch.f5e742a9eade@nixpkgs.nixlore.dev>
In-Reply-To: <422428@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428/commits/f5e742a9eadee5dcfac8dbdd5e67f6d0d5bcf736
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oscrypto/default.nix         | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/oscrypto/default.nix b/pkgs/development/python-modules/oscrypto/default.nix
index 6f3f8e123585..a6966b763c4e 100644
--- a/pkgs/development/python-modules/oscrypto/default.nix
+++ b/pkgs/development/python-modules/oscrypto/default.nix
@@ -8,12 +8,13 @@
   openssl,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "oscrypto";
   version = "1.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -35,14 +36,16 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
-    for file in oscrypto/_openssl/_lib{crypto,ssl}_c{ffi,types}.py; do
-      substituteInPlace $file \
-        --replace "get_library('crypto', 'libcrypto.dylib', '42')" "'${openssl.out}/lib/libcrypto${stdenv.hostPlatform.extensions.sharedLibrary}'" \
-        --replace "get_library('ssl', 'libssl', '44')" "'${openssl.out}/lib/libssl${stdenv.hostPlatform.extensions.sharedLibrary}'"
-    done
+    substituteInPlace oscrypto/_openssl/_libcrypto_c{ffi,types}.py \
+      --replace-fail "get_library('crypto', 'libcrypto.dylib', '42')" "'${openssl.out}/lib/libcrypto${stdenv.hostPlatform.extensions.sharedLibrary}'"
+
+    substituteInPlace oscrypto/_openssl/_libssl_c{ffi,types}.py \
+      --replace-fail "get_library('ssl', 'libssl', '44')" "'${openssl.out}/lib/libssl${stdenv.hostPlatform.extensions.sharedLibrary}'"
   '';
 
-  propagatedBuildInputs = [ asn1crypto ];
+  build-system = [ setuptools ];
+
+  dependencies = [ asn1crypto ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
