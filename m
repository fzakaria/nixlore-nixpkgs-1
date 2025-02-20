From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpgme: 1.24.1 -> 1.24.2
Date: Thu, 20 Feb 2025 02:11:57 +0000
Message-ID: <383535.patch.5032ae475b17@nixpkgs.nixlore.dev>
In-Reply-To: <383535@nixpkgs.nixlore.dev>
References: <383535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383535/commits/5032ae475b1706dbb78859b4ff90c9b12c53fc16
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://dev.gnupg.org/T7524
---
 pkgs/development/libraries/gpgme/default.nix      | 4 ++--
 pkgs/development/python-modules/gpgme/default.nix | 4 +---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
index 8e58fa128aee..a4dccb593338 100644
--- a/pkgs/development/libraries/gpgme/default.nix
+++ b/pkgs/development/libraries/gpgme/default.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation rec {
   pname = "gpgme";
-  version = "1.24.1";
+  version = "1.24.2";
   pyproject = true;
 
   outputs = [
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnupg/gpgme/gpgme-${version}.tar.bz2";
-    hash = "sha256-6gXQJY5xBh1hcWWE7DTO9ZMwqRNAVx7cRreDdJc7qF8=";
+    hash = "sha256-4RsaDjYXd+nlX0igPYkJbiq/CMY9hLcBfP4dzgZjlYE=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/gpgme/default.nix b/pkgs/development/python-modules/gpgme/default.nix
index d2ede05b7fc2..b260516accd0 100644
--- a/pkgs/development/python-modules/gpgme/default.nix
+++ b/pkgs/development/python-modules/gpgme/default.nix
@@ -12,9 +12,7 @@ buildPythonPackage {
   inherit (gpgme) version src;
   pyproject = true;
 
-  patches = gpgme.patches or [ ] ++ [
-    ./python313-support.patch
-  ];
+  patches = gpgme.patches or [ ];
 
   postPatch = ''
     substituteInPlace lang/python/setup.py.in \
