From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] python312Packages.pydy: re-enable tests
Date: Tue, 09 Jul 2024 21:00:38 +0000
Message-ID: <325935.patch.1e3b9de9eaca@nixpkgs.nixlore.dev>
In-Reply-To: <325935@nixpkgs.nixlore.dev>
References: <325935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325935/commits/1e3b9de9eaca957387df8b49d2d639a4c1e0b324
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydy/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/pydy/default.nix b/pkgs/development/python-modules/pydy/default.nix
index 1c858f5d0291..e9b916c888e2 100644
--- a/pkgs/development/python-modules/pydy/default.nix
+++ b/pkgs/development/python-modules/pydy/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   numpy,
   scipy,
   sympy,
@@ -29,9 +28,6 @@ buildPythonPackage rec {
     sympy
   ];
 
-  # tests rely on nose
-  doCheck = pythonOlder "3.12";
-
   nativeCheckInputs = [
     nose
     cython
