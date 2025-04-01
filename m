From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.dbus-python: 1.3.2 -> 1.4.0
Date: Tue, 01 Apr 2025 12:01:53 +0000
Message-ID: <395156.patch.f2355396eafb@nixpkgs.nixlore.dev>
In-Reply-To: <395156@nixpkgs.nixlore.dev>
References: <395156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395156/commits/f2355396eafb598a817bd8d86e45832fde18221e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/dbus-python/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-python/default.nix b/pkgs/development/python-modules/dbus-python/default.nix
index 756cd75ed6ad..12f0246f8401 100644
--- a/pkgs/development/python-modules/dbus-python/default.nix
+++ b/pkgs/development/python-modules/dbus-python/default.nix
@@ -20,7 +20,7 @@ lib.fix (
   finalPackage:
   buildPythonPackage rec {
     pname = "dbus-python";
-    version = "1.3.2";
+    version = "1.4.0";
     pyproject = true;
 
     disabled = isPyPy;
@@ -32,7 +32,7 @@ lib.fix (
 
     src = fetchPypi {
       inherit pname version;
-      hash = "sha256-rWeBkwhhi1BpU3viN/jmjKHH/Mle5KEh/mhFsUGCSPg=";
+      hash = "sha256-mRZm5Jj2Db8+Sbi3Z49VWbimUDT99hquYs3s232Jx3A=";
     };
 
     patches = [
@@ -48,9 +48,6 @@ lib.fix (
       # we provide patchelf natively, not through the python package
       sed -i '/patchelf/d' pyproject.toml
 
-      # dont run autotols configure phase
-      rm configure.ac configure
-
       patchShebangs test/*.sh
     '';
 
