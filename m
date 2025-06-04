From: "Jez Cope" <j.cope@erambler.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bagit: 1.8.1 -> 1.9b2
Date: Wed, 04 Jun 2025 13:17:00 +0000
Message-ID: <413903.patch.27145333ab14@nixpkgs.nixlore.dev>
In-Reply-To: <413903@nixpkgs.nixlore.dev>
References: <413903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413903/commits/27145333ab14bd6a7955272fb0b386905b130773
X-GitHub-Login: jezcope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bagit/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bagit/default.nix b/pkgs/development/python-modules/bagit/default.nix
index 6742f35877c4..28e4bb4b41ab 100644
--- a/pkgs/development/python-modules/bagit/default.nix
+++ b/pkgs/development/python-modules/bagit/default.nix
@@ -5,24 +5,28 @@
   gettext,
   mock,
   pytestCheckHook,
+  setuptools,
   setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "bagit";
-  version = "1.8.1";
-  format = "setuptools";
+  version = "1.9b2";
+  pyproject = true;
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   src = fetchFromGitHub {
     owner = "LibraryOfCongress";
     repo = "bagit-python";
     rev = "v${version}";
-    hash = "sha256-t01P7MPWgOrktuW2zF0TIzt6u/jkLmrpD2OnqawhJaI=";
+    hash = "sha256-IkRMsCrtX8nS0nrxs5B9csMq1YrI75QLDuT8eTPILkw=";
   };
 
   nativeBuildInputs = [
     gettext
-    setuptools-scm
   ];
 
   nativeCheckInputs = [
