From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.snowflake-connector-python: update dependencies
Date: Tue, 17 Sep 2024 18:06:25 +0000
Message-ID: <342599.patch.192f7b218a10@nixpkgs.nixlore.dev>
In-Reply-To: <342599@nixpkgs.nixlore.dev>
References: <342599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342599/commits/192f7b218a10f4a86d9e1d4b1fe942f289817dcb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../snowflake-connector-python/default.nix            | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
index cdf0c3d9a2a4..9cfd5a04e218 100644
--- a/pkgs/development/python-modules/snowflake-connector-python/default.nix
+++ b/pkgs/development/python-modules/snowflake-connector-python/default.nix
@@ -5,17 +5,16 @@
   certifi,
   cffi,
   charset-normalizer,
+  cryptography,
   cython,
   fetchPypi,
   filelock,
   idna,
   keyring,
-  oscrypto,
   packaging,
   pandas,
   platformdirs,
   pyarrow,
-  pycryptodomex,
   pyjwt,
   pyopenssl,
   pythonOlder,
@@ -25,7 +24,6 @@
   sortedcontainers,
   tomlkit,
   typing-extensions,
-  wheel,
 }:
 
 buildPythonPackage rec {
@@ -44,21 +42,18 @@ buildPythonPackage rec {
   build-system = [
     cython
     setuptools
-    wheel
   ];
 
-
   dependencies = [
     asn1crypto
     certifi
     cffi
     charset-normalizer
+    cryptography
     filelock
     idna
-    oscrypto
     packaging
     platformdirs
-    pycryptodomex
     pyjwt
     pyopenssl
     pytz
@@ -68,7 +63,7 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  passthru.optional-dependencies = {
+  optional-dependencies = {
     pandas = [
       pandas
       pyarrow
