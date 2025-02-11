From: "Nathan Henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.objsize: 0.7.0 -> 0.7.1
Date: Tue, 11 Feb 2025 15:15:41 +0000
Message-ID: <381190.patch.d4b36060b71c@nixpkgs.nixlore.dev>
In-Reply-To: <381190@nixpkgs.nixlore.dev>
References: <381190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381190/commits/d4b36060b71c57c77e6985294e0e5cac6eff0549
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes the build for python313, whose tests currently fail
---
 pkgs/development/python-modules/objsize/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/objsize/default.nix b/pkgs/development/python-modules/objsize/default.nix
index f1c9b9c6676b..495f4eaef066 100644
--- a/pkgs/development/python-modules/objsize/default.nix
+++ b/pkgs/development/python-modules/objsize/default.nix
@@ -10,16 +10,16 @@
 
 buildPythonPackage rec {
   pname = "objsize";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "liran-funaro";
     repo = "objsize";
     tag = version;
-    hash = "sha256-wy4Tj+Q+4zymRdoN8Z7wcazJTb2lQ+XHY1Kta02R3R0=";
+    hash = "sha256-l0l80dMVWZqWBK4z53NCU+rKOQl6jRZ1zb2SmMnhs1k=";
   };
 
   nativeBuildInputs = [
