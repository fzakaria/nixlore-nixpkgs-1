From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.safety-schemas: 0.0.10 -> 0.0.11
Date: Thu, 20 Feb 2025 05:38:32 +0000
Message-ID: <383561.patch.2c235c7576d0@nixpkgs.nixlore.dev>
In-Reply-To: <383561@nixpkgs.nixlore.dev>
References: <383561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383561/commits/2c235c7576d097389f56f3876ffe6aae953809a0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/safety-schemas/default.nix            | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/safety-schemas/default.nix b/pkgs/development/python-modules/safety-schemas/default.nix
index 8fb9813726d3..e9fd57784473 100644
--- a/pkgs/development/python-modules/safety-schemas/default.nix
+++ b/pkgs/development/python-modules/safety-schemas/default.nix
@@ -12,15 +12,20 @@
 
 buildPythonPackage rec {
   pname = "safety-schemas";
-  version = "0.0.10";
+  version = "0.0.11";
   pyproject = true;
 
   src = fetchPypi {
     pname = "safety_schemas";
     inherit version;
-    hash = "sha256-Xsg7sZ4XADdI0qSxHkPh8rRHHJQ0Mp6aDYDRBplmuWw=";
+    hash = "sha256-EIBDcuB3ylqV50DMUH5z2Rc2YyhABvyq9XVheboTrJ0=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace hatchling==1.26.3 hatchling
+  '';
+
   build-system = [ hatchling ];
 
   pythonRelaxDeps = [
