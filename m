From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pycapnp: 1.1.0 -> 2.0.0
Date: Mon, 20 Jan 2025 13:06:08 +0000
Message-ID: <375310.patch.17a9ec6ca28b@nixpkgs.nixlore.dev>
In-Reply-To: <375310@nixpkgs.nixlore.dev>
References: <375310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375310/commits/17a9ec6ca28b8b9905c8df328ac6983005925051
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycapnp/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pycapnp/default.nix b/pkgs/development/python-modules/pycapnp/default.nix
index 5276e951b3c7..765b25b70f58 100644
--- a/pkgs/development/python-modules/pycapnp/default.nix
+++ b/pkgs/development/python-modules/pycapnp/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   capnproto,
-  cython,
+  cython_0,
   fetchFromGitHub,
   isPy27,
   isPyPy,
@@ -11,19 +11,19 @@
 
 buildPythonPackage rec {
   pname = "pycapnp";
-  version = "1.1.0";
+  version = "2.0.0";
   format = "setuptools";
   disabled = isPyPy || isPy27;
 
   src = fetchFromGitHub {
     owner = "capnproto";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "1xi6df93ggkpmwckwbi356v7m32zv5qry8s45hvsps66dz438kmi";
+    tag = "v${version}";
+    sha256 = "sha256-SVeBRJMMR1Z8+S+QoiUKGRFGUPS/MlmWLi1qRcGcPoE=";
   };
 
   nativeBuildInputs = [
-    cython
+    cython_0
     pkgconfig
   ];
 
@@ -38,8 +38,5 @@ buildPythonPackage rec {
     homepage = "https://capnproto.github.io/pycapnp/";
     maintainers = [ ];
     license = licenses.bsd2;
-    # No support for capnproto 1.0 yet
-    # https://github.com/capnproto/pycapnp/issues/323
-    broken = lib.versionAtLeast capnproto.version "1.0";
   };
 }
