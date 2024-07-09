From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] python312Packages.nose: use pep517 builder
Date: Tue, 09 Jul 2024 23:46:07 +0000
Message-ID: <325968.patch.749f7b3061e0@nixpkgs.nixlore.dev>
In-Reply-To: <325968@nixpkgs.nixlore.dev>
References: <325968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325968/commits/749f7b3061e00314d8231e78a08cb667b43b1109
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nose/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nose/default.nix b/pkgs/development/python-modules/nose/default.nix
index f864cfb9125f..89395ed8ae7f 100644
--- a/pkgs/development/python-modules/nose/default.nix
+++ b/pkgs/development/python-modules/nose/default.nix
@@ -7,12 +7,13 @@
   python,
   pythonAtLeast,
   coverage,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   version = "1.3.7";
-  format = "setuptools";
   pname = "nose";
+  pyproject = true;
 
   # unmaintained, relies on the imp module
   disabled = pythonAtLeast "3.12";
@@ -22,6 +23,8 @@ buildPythonPackage rec {
     sha256 = "f1bffef9cbc82628f6e7d7b40d7e255aefaa1adb6a1b1d26c69a8b79e6208a98";
   };
 
+  build-system = [ setuptools ];
+
   # 2to3 was removed in setuptools 58
   postPatch = ''
     substituteInPlace setup.py \
