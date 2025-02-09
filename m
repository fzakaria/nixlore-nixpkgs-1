From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.traits: 6.4.3 -> 7.0.2
Date: Sun, 09 Feb 2025 03:35:14 +0000
Message-ID: <380527.patch.f4288c287800@nixpkgs.nixlore.dev>
In-Reply-To: <380527@nixpkgs.nixlore.dev>
References: <380527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380527/commits/f4288c287800e96b08730d1d92875fe33209eee7
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/traits/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/traits/default.nix b/pkgs/development/python-modules/traits/default.nix
index aea469d1523f..e2932c101665 100644
--- a/pkgs/development/python-modules/traits/default.nix
+++ b/pkgs/development/python-modules/traits/default.nix
@@ -9,24 +9,16 @@
 
 buildPythonPackage rec {
   pname = "traits";
-  version = "6.4.3";
+  version = "7.0.2";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-qbv9ngwIt94H6G72TmnLlqKcIQWkO/gyzYsWL6HiL0Q=";
+    hash = "sha256-pWNRWAnLORGXXeWlQgmFXwtv23ymkSpegd4mUp9wQow=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/enthought/traits/commit/a20f2154b2c79eb8550ea9228d1a4415ff51b72a.patch";
-      hash = "sha256-ycStcpxlvmobL3ZXaSbGrXAzk/Tkjs3BJ67lnwZpeVA=";
-      excludes = [ ".github/*" ];
-    })
-  ];
-
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "traits" ];
