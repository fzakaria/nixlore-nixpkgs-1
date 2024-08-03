From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite-utils: 3.36 -> 3.37
Date: Sat, 03 Aug 2024 04:37:30 +0000
Message-ID: <331919.patch.6ee13eb460da@nixpkgs.nixlore.dev>
In-Reply-To: <331919@nixpkgs.nixlore.dev>
References: <331919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331919/commits/6ee13eb460daa940b2c587bf44423daef85247d9
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlite-utils/default.nix          | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
index 99800ceadbcf..d38642804cc1 100644
--- a/pkgs/development/python-modules/sqlite-utils/default.nix
+++ b/pkgs/development/python-modules/sqlite-utils/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pythonOlder,
   click,
   click-default-group,
@@ -17,14 +17,16 @@
 
 buildPythonPackage rec {
   pname = "sqlite-utils";
-  version = "3.36";
+  version = "3.37";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-3MMROU/obcFvZQN7AHXiOO/P0uEuZdU+0ZaVRQKZbzw=";
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "sqlite-utils";
+    rev = version;
+    hash = "sha256-M6PbP4/HRw9EfCtZl4zzQjE7Blcs/Icpw2aSe8f0ZTs=";
   };
 
   postPatch = ''
