From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.moderngl: switch to pypa build
Date: Tue, 13 Aug 2024 17:02:31 +0000
Message-ID: <334433.patch.e921b41e2a8f@nixpkgs.nixlore.dev>
In-Reply-To: <334433@nixpkgs.nixlore.dev>
References: <334433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334433/commits/e921b41e2a8f0f88c8fd936c4c9b3fe053321ae5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moderngl/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moderngl/default.nix b/pkgs/development/python-modules/moderngl/default.nix
index 8666026439a8..1d0d915b9cba 100644
--- a/pkgs/development/python-modules/moderngl/default.nix
+++ b/pkgs/development/python-modules/moderngl/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   libGL,
   libX11,
+  setuptools,
   glcontext,
   pythonOlder,
 }:
@@ -11,7 +12,7 @@
 buildPythonPackage rec {
   pname = "moderngl";
   version = "5.11.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -20,12 +21,14 @@ buildPythonPackage rec {
     hash = "sha256-rEVNXqhDHy9/DJXijaIEPb0wNTjChH/uBXA55AfdGRE=";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [
     libGL
     libX11
   ];
 
-  propagatedBuildInputs = [ glcontext ];
+  dependencies = [ glcontext ];
 
   # Tests need a display to run.
   doCheck = false;
