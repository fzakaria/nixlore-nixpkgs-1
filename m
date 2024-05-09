From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python311Packages.superqt: add optional-dependencies
Date: Thu, 09 May 2024 15:57:08 +0000
Message-ID: <310365.patch.fbcc96d8f2fb@nixpkgs.nixlore.dev>
In-Reply-To: <310365@nixpkgs.nixlore.dev>
References: <310365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310365/commits/fbcc96d8f2fb56bb275114dc3149b73076a9177f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/superqt/default.nix          | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/superqt/default.nix b/pkgs/development/python-modules/superqt/default.nix
index d6e814974e84..032c4e13bb49 100644
--- a/pkgs/development/python-modules/superqt/default.nix
+++ b/pkgs/development/python-modules/superqt/default.nix
@@ -4,12 +4,16 @@
   fetchFromGitHub,
   hatch-vcs,
   hatchling,
+  pint,
+  pygments,
   pyqt5,
-  qtpy,
-  typing-extensions,
+  pyqt6,
+  pyside2,
+  pyside6,
   pytestCheckHook,
-  pygments,
   pythonOlder,
+  qtpy,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -38,6 +42,13 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  passthru.optional-dependencies = {
+    quantity = [ pint ];
+    pyside2 = [ pyside2 ];
+    pyside6 = [ pyside6 ];
+    pyqt6 = [ pyqt6 ];
+  };
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   doCheck = false; # Segfaults...
