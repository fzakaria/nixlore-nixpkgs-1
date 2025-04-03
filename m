From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python313Packages.pushover-complete: fix and modernize build
Date: Thu, 03 Apr 2025 21:35:22 +0000
Message-ID: <395862.patch.282668a6cf70@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/282668a6cf707436f4f5a175dd8ace6e60ab619e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pushover-complete/default.nix      | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pushover-complete/default.nix b/pkgs/development/python-modules/pushover-complete/default.nix
index 9b8a2e5f06d7..855be914b0c3 100644
--- a/pkgs/development/python-modules/pushover-complete/default.nix
+++ b/pkgs/development/python-modules/pushover-complete/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPy27,
+  setuptools,
   requests,
   six,
   pytestCheckHook,
@@ -13,16 +13,17 @@
 buildPythonPackage rec {
   pname = "pushover-complete";
   version = "1.2.0";
-  format = "setuptools";
-  disabled = isPy27;
+  pyproject = true;
 
   src = fetchPypi {
     pname = "pushover_complete";
     inherit version;
-    sha256 = "sha256-v0+JgShJMEdVXJ1xZD4UCKZzgV+uOuOstPn3nWtHDJw=";
+    hash = "sha256-v0+JgShJMEdVXJ1xZD4UCKZzgV+uOuOstPn3nWtHDJw=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     requests
     six
   ];
