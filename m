From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] python311Packages.avro3k: modernize
Date: Mon, 12 Aug 2024 02:01:41 +0000
Message-ID: <334030.patch.445bbd6b0475@nixpkgs.nixlore.dev>
In-Reply-To: <334030@nixpkgs.nixlore.dev>
References: <334030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334030/commits/445bbd6b0475965b3fb58b94f057d270f74af746
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/avro3k/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/avro3k/default.nix b/pkgs/development/python-modules/avro3k/default.nix
index a2e9c344c564..cc85bb4611a6 100644
--- a/pkgs/development/python-modules/avro3k/default.nix
+++ b/pkgs/development/python-modules/avro3k/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   isPy3k,
 }:
 
 buildPythonPackage rec {
   pname = "avro3k";
   version = "1.7.7-SNAPSHOT";
-  format = "setuptools";
+  pyproject = true;
   disabled = !isPy3k;
 
   src = fetchPypi {
@@ -19,9 +20,11 @@ buildPythonPackage rec {
   # setuptools.extern.packaging.version.InvalidVersion: Invalid version: '1.7.7-SNAPSHOT'
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "1.7.7-SNAPSHOT" "1.7.7"
+      --replace-fail "1.7.7-SNAPSHOT" "1.7.7"
   '';
 
+  build-system = [ setuptools ];
+
   doCheck = false; # No such file or directory: './run_tests.py
 
   meta = with lib; {
