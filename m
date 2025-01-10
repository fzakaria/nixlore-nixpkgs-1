From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.tess: unstable-2019-05-17 -> 0.3.1
Date: Fri, 10 Jan 2025 14:59:04 +0000
Message-ID: <372675.patch.2a522cfa37b3@nixpkgs.nixlore.dev>
In-Reply-To: <372675@nixpkgs.nixlore.dev>
References: <372675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372675/commits/2a522cfa37b3238bb6fabee0084b5012d8681a6e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tess/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/tess/default.nix b/pkgs/development/python-modules/tess/default.nix
index d0443f82392a..9b7a543ec708 100644
--- a/pkgs/development/python-modules/tess/default.nix
+++ b/pkgs/development/python-modules/tess/default.nix
@@ -1,22 +1,20 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
   cython,
   numpy,
   scipy,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "tess";
-  version = "unstable-2019-05-07";
+  version = "0.3.1";
   format = "setuptools";
 
-  src = fetchFromGitHub {
-    owner = "wackywendell";
-    repo = "tess";
-    rev = "22c19df952732f9749637d1bf6d7b676b6c7b26c";
-    sha256 = "0pj18nrfx749fjc6bjdk5r3g1104c6jy6xg7jrpmssllhypbb1m4";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-5Ic06+K7CWRh1t2v3aJ5JlBACvHXqQyYzvU71jZJFtI=";
   };
 
   buildInputs = [ cython ];
