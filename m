From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydal: fix Darwin build
Date: Mon, 19 May 2025 08:40:31 +0000
Message-ID: <408648.patch.45c5fa41dc29@nixpkgs.nixlore.dev>
In-Reply-To: <408648@nixpkgs.nixlore.dev>
References: <408648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408648/commits/45c5fa41dc295d48ef026b954cf413286cca31a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c32a49ef8f9b5d8217abf01c4d13f35217c6b133)
---
 pkgs/development/python-modules/pydal/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pydal/default.nix b/pkgs/development/python-modules/pydal/default.nix
index 8661a0362876..c98e0d84bb8d 100644
--- a/pkgs/development/python-modules/pydal/default.nix
+++ b/pkgs/development/python-modules/pydal/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
@@ -42,6 +43,11 @@ buildPythonPackage rec {
     "--deselect=tests/validators.py::TestValidators::test_IS_IN_DB"
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # socket.gaierror: [Errno 8] nodename nor servname provided, or not known
+    "test_scheduler"
+  ];
+
   pythonImportsCheck = [ "pydal" ];
 
   meta = with lib; {
