From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] avogadrolibs: 1.99.0 -> 1.100.0
Date: Mon, 03 Feb 2025 10:30:22 +0000
Message-ID: <379066.patch.6e50a46cfe66@nixpkgs.nixlore.dev>
In-Reply-To: <379066@nixpkgs.nixlore.dev>
References: <379066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379066/commits/6e50a46cfe662915f604b03ba0a50843e29cb330
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/avogadrolibs/default.nix      | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix b/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
index c362a76b2226..b5283e40a458 100644
--- a/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
+++ b/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
@@ -49,13 +49,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "avogadrolibs";
-  version = "1.99.0";
+  version = "1.100.0";
 
   src = fetchFromGitHub {
     owner = "OpenChemistry";
     repo = pname;
     rev = version;
-    hash = "sha256-3jUbzEd7tUeHlVFAO9KJ+LOQlkLzJQvwmHp8gOriZRI=";
+    hash = "sha256-zDn5cgMBJYM27mfQHujxhIf4ZTljFxvFrKl7pNa4K9E=";
   };
 
   postUnpack = ''
@@ -64,15 +64,6 @@ stdenv.mkDerivation rec {
     cp -r ${fragmentsRepo} fragments
   '';
 
-  patches = [
-    # Fix a Cmake error when searching the fragments directory.
-    # Can be removed upon next release
-    (fetchpatch {
-      url = "https://github.com/OpenChemistry/avogadrolibs/commit/6e2e84dbb088a40d69117c1836f4306792f57acd.patch";
-      hash = "sha256-0tY9kHh6e5IDZQ8cWPgTpwIBhfZQlgUEZbPHOmtOVUQ=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     wrapQtAppsHook
