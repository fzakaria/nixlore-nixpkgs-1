From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python312Packages.holoview: order inputs; no with lib; in meta
Date: Sun, 20 Oct 2024 21:11:10 +0000
Message-ID: <350096.patch.1cd19c7ac467@nixpkgs.nixlore.dev>
In-Reply-To: <350096@nixpkgs.nixlore.dev>
References: <350096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350096/commits/1cd19c7ac46711ba34c33a9417b8d536c093c792
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/holoviews/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/holoviews/default.nix b/pkgs/development/python-modules/holoviews/default.nix
index eb17dd053400..51f7dbeedabd 100644
--- a/pkgs/development/python-modules/holoviews/default.nix
+++ b/pkgs/development/python-modules/holoviews/default.nix
@@ -1,15 +1,19 @@
 {
   lib,
   buildPythonPackage,
-  colorcet,
   fetchPypi,
+  pythonOlder,
+
+  # build-system
   hatch-vcs,
   hatchling,
+
+  # dependencies
+  colorcet,
   numpy,
   pandas,
   panel,
   param,
-  pythonOlder,
   pyviz-comms,
 }:
 
@@ -44,11 +48,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "holoviews" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python data analysis and visualization seamless and simple";
     mainProgram = "holoviews";
     homepage = "https://www.holoviews.org/";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
