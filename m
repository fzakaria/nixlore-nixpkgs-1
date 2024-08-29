From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.phply: use python conventions
Date: Thu, 29 Aug 2024 16:18:13 +0000
Message-ID: <338217.patch.6228b8ea76c5@nixpkgs.nixlore.dev>
In-Reply-To: <338217@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217/commits/6228b8ea76c5d4f91b5639fa01add7ff84e5ccfd
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/phply/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/phply/default.nix b/pkgs/development/python-modules/phply/default.nix
index 5844e92d2807..b3550f79a49f 100644
--- a/pkgs/development/python-modules/phply/default.nix
+++ b/pkgs/development/python-modules/phply/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   ply,
   pytestCheckHook,
 }:
@@ -10,12 +11,15 @@ buildPythonPackage rec {
   pname = "phply";
   version = "1.2.6";
 
+  pyproject = true;
+
   src = fetchPypi {
-    pname = "phply";
-    inherit version;
-    sha256 = "sha256-Cyd3TShfUHo0RYBaBfj7KZj1bXCScPeLiSCLZbDYSRc=";
+    inherit pname version;
+    hash = "sha256-Cyd3TShfUHo0RYBaBfj7KZj1bXCScPeLiSCLZbDYSRc=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [ ply ];
 
   nativeCheckInputs = [ pytestCheckHook ];
