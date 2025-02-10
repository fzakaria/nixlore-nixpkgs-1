From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rioxarray: drop patch applied upstream
Date: Mon, 10 Feb 2025 07:33:15 +0000
Message-ID: <380832.patch.4f630e0e9215@nixpkgs.nixlore.dev>
In-Reply-To: <380832@nixpkgs.nixlore.dev>
References: <380832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380832/commits/4f630e0e92150cbdc1703aed4e8c46cc5a2f55c4
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rioxarray/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/python-modules/rioxarray/default.nix b/pkgs/development/python-modules/rioxarray/default.nix
index 21000c1241b0..483598a8d7f6 100644
--- a/pkgs/development/python-modules/rioxarray/default.nix
+++ b/pkgs/development/python-modules/rioxarray/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   setuptools,
@@ -33,14 +32,6 @@ buildPythonPackage rec {
     hash = "sha256-HNtMLY83e6MQakIlmsJohmhjDWiM5/hqq25qSY1dPBw=";
   };
 
-  patches = [
-    # https://github.com/corteva/rioxarray/issues/836
-    (fetchpatch {
-      url = "https://github.com/corteva/rioxarray/commit/6294b7468587b8c243ee4f561a90ca8de90ea0f1.patch";
-      hash = "sha256-0IvDAr17ymMN1J2vC1U3z/2N1Np1RaRjCAODZthQz8g=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
