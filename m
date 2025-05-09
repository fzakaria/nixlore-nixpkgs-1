From: "Martin Schwaighofer" <3856390+mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.tuf: update to get sigstore working
Date: Fri, 09 May 2025 18:38:56 +0000
Message-ID: <405679.patch.f84332310829@nixpkgs.nixlore.dev>
In-Reply-To: <405679@nixpkgs.nixlore.dev>
References: <405679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405679/commits/f84332310829a23e4c5ef3567b932e2643f12fe8
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tuf/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tuf/default.nix b/pkgs/development/python-modules/tuf/default.nix
index 2e36e0b3b56e..a20a1f10e0cf 100644
--- a/pkgs/development/python-modules/tuf/default.nix
+++ b/pkgs/development/python-modules/tuf/default.nix
@@ -2,17 +2,19 @@
   lib,
   buildPythonPackage,
   ed25519,
+  freezegun,
   fetchFromGitHub,
   hatchling,
   pytestCheckHook,
   pythonOlder,
+  flit-core,
   requests,
   securesystemslib,
 }:
 
 buildPythonPackage rec {
   pname = "tuf";
-  version = "5.1.0";
+  version = "6.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,10 +23,13 @@ buildPythonPackage rec {
     owner = "theupdateframework";
     repo = "python-tuf";
     tag = "v${version}";
-    hash = "sha256-Qv9SH4ObC7bgPLd2Wu5XynBddlW6pycwLwaKhZ+l61k=";
+    hash = "sha256-CPbZOpUYi7MWKLMj7kwTsmEkxLCf4wU7IOCcbzMkPlU=";
   };
 
-  build-system = [ hatchling ];
+  build-system = [
+    flit-core
+    hatchling
+  ];
 
   dependencies =
     [
@@ -34,6 +39,10 @@ buildPythonPackage rec {
     ++ securesystemslib.optional-dependencies.pynacl
     ++ securesystemslib.optional-dependencies.crypto;
 
+  checkInputs = [
+    freezegun
+  ];
+
   nativeCheckInputs = [
     ed25519
     pytestCheckHook
