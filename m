From: "kiran" <kiran@kryali.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove legacy patches (todo: verify merged)
Date: Sat, 07 Sep 2024 15:19:08 +0000
Message-ID: <340322.patch.35ab98f05154@nixpkgs.nixlore.dev>
In-Reply-To: <340322@nixpkgs.nixlore.dev>
References: <340322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340322/commits/35ab98f05154c40a447b4a4f02c8115fd5c7dde2
X-GitHub-Login: kryali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/paramiko/default.nix            | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
index fffaa23ddd91..b7f53a16ab1d 100644
--- a/pkgs/development/python-modules/paramiko/default.nix
+++ b/pkgs/development/python-modules/paramiko/default.nix
@@ -25,19 +25,7 @@ buildPythonPackage rec {
     hash = "sha256-ixUwKHCvf2ZS8uA4l1wdKXPwYEbLXX1lNVZos+y+zgw=";
   };
 
-  patches = [
-    # Fix usage of dsa keys
-    # https://github.com/paramiko/paramiko/pull/1606/
-    (fetchpatch {
-      url = "https://github.com/paramiko/paramiko/commit/18e38b99f515056071fb27b9c1a4f472005c324a.patch";
-      hash = "sha256-bPDghPeLo3NiOg+JwD5CJRRLv2VEqmSx1rOF2Tf8ZDA=";
-    })
-    (fetchpatch {
-      name = "paramiko-pytest8-compat.patch";
-      url = "https://github.com/paramiko/paramiko/commit/d71046151d9904df467ff72709585cde39cdd4ca.patch";
-      hash = "sha256-4CTIZ9BmzRdh+HOwxSzfM9wkUGJOnndctK5swqqsIvU=";
-    })
-  ];
+  patches = [ ];
 
   propagatedBuildInputs = [
     bcrypt
