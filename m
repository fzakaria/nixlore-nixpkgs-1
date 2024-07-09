From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] python312Packages.lockfile: re-enable tests
Date: Tue, 09 Jul 2024 23:46:14 +0000
Message-ID: <325968.patch.7328dcbe9471@nixpkgs.nixlore.dev>
In-Reply-To: <325968@nixpkgs.nixlore.dev>
References: <325968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325968/commits/7328dcbe94711a4e7f2d96eb04324eaa972e3342
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lockfile/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/lockfile/default.nix b/pkgs/development/python-modules/lockfile/default.nix
index 0a0b906e9122..5423a1abb300 100644
--- a/pkgs/development/python-modules/lockfile/default.nix
+++ b/pkgs/development/python-modules/lockfile/default.nix
@@ -5,7 +5,6 @@
   setuptools,
   pbr,
   nose,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -23,9 +22,6 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  # tests rely on nose
-  doCheck = pythonOlder "3.12";
-
   nativeCheckInputs = [ nose ];
 
   checkPhase = ''
