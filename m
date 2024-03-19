From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.scipy: remove nose dependency
Date: Tue, 19 Mar 2024 02:54:35 +0000
Message-ID: <297090.patch.0f8f7d097ae3@nixpkgs.nixlore.dev>
In-Reply-To: <297090@nixpkgs.nixlore.dev>
References: <297090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297090/commits/0f8f7d097ae35dc3bd53d82a0caf87744f23b1db
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows the package to build with Python 3.12, which currently isn't
supported by Nixpkgs's nose (1.3.7) expression.
---
 pkgs/development/python-modules/scipy/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index b2a58d71c0b1..5da5e881bb00 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -13,7 +13,6 @@
 , pkg-config
 , pythran
 , wheel
-, nose
 , setuptools
 , hypothesis
 , pytestCheckHook
@@ -115,7 +114,6 @@ in buildPythonPackage {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
-    nose
     hypothesis
     pytestCheckHook
     pytest-xdist
