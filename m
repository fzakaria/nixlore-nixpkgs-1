From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.gattlib: switch to pyproject = true
Date: Fri, 10 Jan 2025 15:24:26 +0000
Message-ID: <372684.patch.493d7f0cba15@nixpkgs.nixlore.dev>
In-Reply-To: <372684@nixpkgs.nixlore.dev>
References: <372684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372684/commits/493d7f0cba1585b66e1e6f74334630d4a226fbd4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gattlib/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/gattlib/default.nix b/pkgs/development/python-modules/gattlib/default.nix
index beb2e482d723..ed264beccb59 100644
--- a/pkgs/development/python-modules/gattlib/default.nix
+++ b/pkgs/development/python-modules/gattlib/default.nix
@@ -3,23 +3,19 @@
   buildPythonPackage,
   fetchFromGitHub,
   substituteAll,
-
-  # build
   pkg-config,
   glibc,
   python,
-
-  # runtime
+  setuptools,
   bluez,
   boost,
   glib,
-
 }:
 
 buildPythonPackage rec {
   pname = "gattlib";
   version = "20210616";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oscaracena";
@@ -39,6 +35,8 @@ buildPythonPackage rec {
     })
   ];
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [
     pkg-config
     glibc
