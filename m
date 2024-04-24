From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.platformdirs: 4.2.0 -> 4.2.1
Date: Wed, 24 Apr 2024 05:51:28 +0000
Message-ID: <306458.patch.045c47d975fc@nixpkgs.nixlore.dev>
In-Reply-To: <306458@nixpkgs.nixlore.dev>
References: <306458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306458/commits/045c47d975fcff7a204d2e2d45664798e3206e25
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/platformdirs/platformdirs/compare/refs/tags/4.2.0...4.2.1

Changelog: https://github.com/platformdirs/platformdirs/releases/tag/4.2.1
---
 .../python-modules/platformdirs/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/platformdirs/default.nix b/pkgs/development/python-modules/platformdirs/default.nix
index 7c45f33cb598..205b5c35541c 100644
--- a/pkgs/development/python-modules/platformdirs/default.nix
+++ b/pkgs/development/python-modules/platformdirs/default.nix
@@ -11,19 +11,19 @@
 
 buildPythonPackage rec {
   pname = "platformdirs";
-  version = "4.2.0";
-  format = "pyproject";
+  version = "4.2.1";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-DjRqOIkyhkA3Z1gl2o78R4kp23qJBj+pRmDBld8AbDI=";
+    hash = "sha256-/QhsJnxNxSZRnS02sNV1p+fChYFGtpKQg3I3b1JqxX8=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     hatchling
     hatch-vcs
   ];
