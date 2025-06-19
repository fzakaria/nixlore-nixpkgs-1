From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.semchunk: 3.2.1 -> 3.2.2
Date: Thu, 19 Jun 2025 00:18:57 +0000
Message-ID: <418006.patch.60d3651e0f71@nixpkgs.nixlore.dev>
In-Reply-To: <418006@nixpkgs.nixlore.dev>
References: <418006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418006/commits/60d3651e0f71adead02f0ed5440de16a1ceea0e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/semchunk/default.nix           | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/semchunk/default.nix b/pkgs/development/python-modules/semchunk/default.nix
index 82f5cf5bb95d..a8025a976419 100644
--- a/pkgs/development/python-modules/semchunk/default.nix
+++ b/pkgs/development/python-modules/semchunk/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   mpire,
   tqdm,
@@ -9,12 +9,14 @@
 
 buildPythonPackage rec {
   pname = "semchunk";
-  version = "3.2.1";
+  version = "3.2.2";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-6kWJMEf2PfG5L1UhRKIEc+zksASsPZLP6SYB/X0ygbA=";
+  src = fetchFromGitHub {
+    owner = "isaacus-dev";
+    repo = "semchunk";
+    tag = "v${version}";
+    hash = "sha256-bZe5QOFYY0LUUhv2T8B5xuzpCQ0XHtgS3ef12ZhxKvw=";
   };
 
   build-system = [
@@ -32,7 +34,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "A fast, lightweight and easy-to-use Python library for splitting text into semantically meaningful chunks";
-    homepage = "https://pypi.org/project/semchunk/";
+    changelog = "https://github.com/isaacus-dev/semchunk/releases/tag/v${version}";
+    homepage = "https://github.com/isaacus-dev/semchunk";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ booxter ];
   };
