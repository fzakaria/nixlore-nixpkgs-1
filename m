From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pyeapi: fix re-tag
Date: Thu, 22 Aug 2024 13:35:06 +0000
Message-ID: <336542.patch.1e5d59a44f08@nixpkgs.nixlore.dev>
In-Reply-To: <336542@nixpkgs.nixlore.dev>
References: <336542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336542/commits/1e5d59a44f08338cf8cded36bdcce239d079fee9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyeapi/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pyeapi/default.nix b/pkgs/development/python-modules/pyeapi/default.nix
index 190ea1c9beae..8ec6b73862e7 100644
--- a/pkgs/development/python-modules/pyeapi/default.nix
+++ b/pkgs/development/python-modules/pyeapi/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   setuptools,
   mock,
   netaddr,
@@ -20,19 +19,10 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "arista-eosplus";
     repo = "pyeapi";
-    rev = "refs/tags/v.${version}";
-    hash = "sha256-KDtL+ed9t9QoHVSVR2RQ+1Pll6CJuPrCamNem3keZRo=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-eGNBQSnYMC9YVCw5mBRH6XRq139AcqFm6HnO2FUzLEE=";
   };
 
-  patches = [
-    # Replace imp, https://github.com/arista-eosplus/pyeapi/pull/295
-    (fetchpatch {
-      name = "replace-imp.patch";
-      url = "https://github.com/arista-eosplus/pyeapi/commit/1f2d8e1fa61566082ccb11a1a17e0f3d8a0c89df.patch";
-      hash = "sha256-ONviRU6eUUZ+TTJ4F41ZXqavW7RIi1MBO7s7OsnWknk=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [ netaddr ];
