From: "Andreas Zweili" <andreas@zweili.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zipfile2: Mark as broken on Python 3.12
Date: Sat, 25 May 2024 11:07:19 +0000
Message-ID: <314557.patch.d1828e7501f7@nixpkgs.nixlore.dev>
In-Reply-To: <314557@nixpkgs.nixlore.dev>
References: <314557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314557/commits/d1828e7501f7a035feebe345521292ccd3aabec9
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
