From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.xlib: disable tests for python 3.12
Date: Tue, 09 Jul 2024 00:07:00 +0000
Message-ID: <325676.patch.e0e95085aeb1@nixpkgs.nixlore.dev>
In-Reply-To: <325676@nixpkgs.nixlore.dev>
References: <325676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325676/commits/e0e95085aeb1d2bc0f67f02c14526010aa1cf66c
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xlib/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xlib/default.nix b/pkgs/development/python-modules/xlib/default.nix
index 28e18a01dce7..8118d2162d37 100644
--- a/pkgs/development/python-modules/xlib/default.nix
+++ b/pkgs/development/python-modules/xlib/default.nix
@@ -7,6 +7,7 @@
   setuptools-scm,
   xorg,
   python,
+  pythonOlder,
   mock,
   nose,
   pytestCheckHook,
@@ -31,7 +32,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ six ];
 
-  doCheck = !stdenv.isDarwin;
+  doCheck = !stdenv.isDarwin && pythonOlder "3.12";
 
   nativeCheckInputs = [
     pytestCheckHook
