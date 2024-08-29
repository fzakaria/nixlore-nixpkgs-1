From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python3Packages.siphashc: inherit pname in fetchPypi, fix license
Date: Thu, 29 Aug 2024 16:18:22 +0000
Message-ID: <338217.patch.bc954ef10b6d@nixpkgs.nixlore.dev>
In-Reply-To: <338217@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217/commits/bc954ef10b6d7f0e054e8df01e7d02aca312585f
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/siphashc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/siphashc/default.nix b/pkgs/development/python-modules/siphashc/default.nix
index 76c9ea7ad5c0..639f06ead5f1 100644
--- a/pkgs/development/python-modules/siphashc/default.nix
+++ b/pkgs/development/python-modules/siphashc/default.nix
@@ -13,8 +13,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   src = fetchPypi {
-    pname = "siphashc";
-    inherit version;
+    inherit pname version;
     sha256 = "sha256-ptNpy7VkUXHbjvdir6v+eYOmtQ/j8XPXq4lj7ceS/5s=";
   };
 
@@ -25,7 +24,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python c-module for siphash";
     homepage = "https://github.com/WeblateOrg/siphashc";
-    license = licenses.mit;
+    changelog = "https://github.com/WeblateOrg/siphashc/blob/${version}/CHANGES.rst";
+    license = licenses.isc;
     maintainers = with maintainers; [ erictapen ];
   };
 }
