From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] python312Packages.oslo-log: 6.2.0 -> 7.1.0
Date: Wed, 30 Apr 2025 22:40:03 +0000
Message-ID: <403165.patch.e4d297876dc4@nixpkgs.nixlore.dev>
In-Reply-To: <403165@nixpkgs.nixlore.dev>
References: <403165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403165/commits/e4d297876dc47f92731e3319a842cdca816513ad
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/oslo.log/compare/refs/tags/6.2.0...refs/tags/7.1.0
---
 pkgs/development/python-modules/oslo-log/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-log/default.nix b/pkgs/development/python-modules/oslo-log/default.nix
index f488d317c00c..7e34fb1f7cc3 100644
--- a/pkgs/development/python-modules/oslo-log/default.nix
+++ b/pkgs/development/python-modules/oslo-log/default.nix
@@ -8,6 +8,7 @@
   setuptools,
 
   # dependencies
+  debtcollector,
   oslo-config,
   oslo-context,
   oslo-serialization,
@@ -24,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "oslo-log";
-  version = "6.2.0";
+  version = "7.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "oslo.log";
     tag = version;
-    hash = "sha256-IEhIhGE95zZiWp602rFc+NLco/Oyx9XEL5e2RExNBMs=";
+    hash = "sha256-ybWrNwP9L7iOzft10TgRFxA4mCRDVozVC2ZAopgITqo=";
   };
 
   # Manually set version because prb wants to get it from the git upstream repository (and we are
@@ -41,6 +42,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
+    debtcollector
     oslo-config
     oslo-context
     oslo-serialization
