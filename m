From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dataset: use sqlalchemy_1_4
Date: Sat, 08 Feb 2025 04:20:08 +0000
Message-ID: <380276.patch.3ef0b7d54955@nixpkgs.nixlore.dev>
In-Reply-To: <380276@nixpkgs.nixlore.dev>
References: <380276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380276/commits/3ef0b7d54955bc40dbdb249f31d29db3c5ed427f
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dataset/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dataset/default.nix b/pkgs/development/python-modules/dataset/default.nix
index 778082fc276f..88ba3b024da0 100644
--- a/pkgs/development/python-modules/dataset/default.nix
+++ b/pkgs/development/python-modules/dataset/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
   fetchPypi,
   pythonOlder,
-  sqlalchemy,
+  sqlalchemy_1_4,
 }:
 
 buildPythonPackage rec {
@@ -21,9 +21,11 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    alembic
+    (alembic.override { sqlalchemy = sqlalchemy_1_4; })
     banal
-    sqlalchemy
+    # SQLAlchemy >= 2.0.0 is unsupported
+    # https://github.com/pudo/dataset/issues/411
+    sqlalchemy_1_4
   ];
 
   # checks attempt to import nonexistent module 'test.test' and fail
@@ -36,8 +38,5 @@ buildPythonPackage rec {
     homepage = "https://dataset.readthedocs.io";
     license = licenses.mit;
     maintainers = with maintainers; [ xfnw ];
-    # SQLAlchemy >= 2.0.0 is unsupported
-    # https://github.com/pudo/dataset/issues/411
-    broken = true;
   };
 }
