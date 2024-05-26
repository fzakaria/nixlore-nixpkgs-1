From: "Andreas Zweili" <andreas@zweili.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zipfile2: Mark as broken on Python 3.12
Date: Sun, 26 May 2024 21:23:23 +0000
Message-ID: <314949.patch.9b92ac6e5d55@nixpkgs.nixlore.dev>
In-Reply-To: <314949@nixpkgs.nixlore.dev>
References: <314949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314949/commits/9b92ac6e5d55bf13e26845943ecbcd17b22d2cd3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1828e7501f7a035feebe345521292ccd3aabec9)
---
 pkgs/development/python-modules/zipfile2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/zipfile2/default.nix b/pkgs/development/python-modules/zipfile2/default.nix
index e16a0cc6b25b..967497c00966 100644
--- a/pkgs/development/python-modules/zipfile2/default.nix
+++ b/pkgs/development/python-modules/zipfile2/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -25,5 +26,6 @@ buildPythonPackage rec {
     description = "A backwards-compatible improved zipfile class";
     maintainers = with maintainers; [ genericnerdyusername ];
     license = licenses.psfl;
+    broken = pythonAtLeast "3.12"; # tests are failing because the signature of ZipInfo._decodeExtra changed
   };
 }
