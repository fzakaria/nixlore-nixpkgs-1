From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python312Packages.xlib: disable tests for python 3.12"
Date: Tue, 09 Jul 2024 14:48:16 +0000
Message-ID: <325872.patch.6c82ba40136f@nixpkgs.nixlore.dev>
In-Reply-To: <325872@nixpkgs.nixlore.dev>
References: <325872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325872/commits/6c82ba40136f0191f53a31d69def74c4a3b0a8ce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e0e95085aeb1d2bc0f67f02c14526010aa1cf66c.
---
 pkgs/development/python-modules/xlib/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xlib/default.nix b/pkgs/development/python-modules/xlib/default.nix
index aef20fb59e26..d01c81883e54 100644
--- a/pkgs/development/python-modules/xlib/default.nix
+++ b/pkgs/development/python-modules/xlib/default.nix
@@ -8,7 +8,6 @@
   setuptools-scm,
   xorg,
   python,
-  pythonOlder,
   mock,
   pynose,
   pytestCheckHook,
@@ -35,7 +34,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ six ];
 
-  doCheck = !stdenv.isDarwin && pythonOlder "3.12";
+  doCheck = !stdenv.isDarwin;
 
   nativeCheckInputs = [
     pytestCheckHook
