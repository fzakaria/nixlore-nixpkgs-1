From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/99] python313Packages.pydash: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:03:30 +0000
Message-ID: <413119.patch.8e9fe51ab290@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/8e9fe51ab290f5bfb47ae9bff18a70e937d25574
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydash/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pydash/default.nix b/pkgs/development/python-modules/pydash/default.nix
index 356ce206b1de..27f1675ccdf3 100644
--- a/pkgs/development/python-modules/pydash/default.nix
+++ b/pkgs/development/python-modules/pydash/default.nix
@@ -5,6 +5,7 @@
   invoke,
   mock,
   pytest7CheckHook,
+  pytest-cov-stub,
   pythonOlder,
   setuptools,
   sphinx-rtd-theme,
@@ -25,11 +26,6 @@ buildPythonPackage rec {
     hash = "sha256-4zNljz0U/iQd2DMC43qkdOY/mwtPlizgLmoaB7BVmxw=";
   };
 
-  postPatch = ''
-    sed -i "/--cov/d" pyproject.toml
-    sed -i "/--no-cov/d" pyproject.toml
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [ typing-extensions ];
@@ -38,6 +34,7 @@ buildPythonPackage rec {
     invoke
     mock
     pytest7CheckHook
+    pytest-cov-stub
     sphinx-rtd-theme
   ];
 
