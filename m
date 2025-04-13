From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.uvloop: patch for broken tests
Date: Sun, 13 Apr 2025 13:00:39 +0000
Message-ID: <398352.patch.86f47244a248@nixpkgs.nixlore.dev>
In-Reply-To: <398352@nixpkgs.nixlore.dev>
References: <398352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398352/commits/86f47244a248e37e608bcdc8101f1d42e8dbe688
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/MagicStack/uvloop/pull/662
https://github.com/MagicStack/uvloop/pull/663
---
 .../development/python-modules/uvloop/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index 5976e3249e2e..bfd76cc425bc 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   pythonOlder,
   fetchPypi,
+  fetchpatch,
 
   # build-system
   cython,
@@ -32,6 +33,20 @@ buildPythonPackage rec {
     hash = "sha256-O/ErD9poRHgGp62Ee/pZFhMXcnXTW2ckse5XP6o3BOM=";
   };
 
+  patches = [
+    # fix test failures on Python 3.13
+    # (remove on next update)
+    (fetchpatch {
+      url = "https://github.com/MagicStack/uvloop/commit/96b7ed31afaf02800d779a395591da6a2c8c50e1.patch";
+      hash = "sha256-Nbe3BuIuwlylll5fIYij+OiP90ZeFNI0GKHK9SwWRk8=";
+      excludes = [ ".github/workflows/tests.yml" ];
+    })
+    (fetchpatch {
+      url = "https://github.com/MagicStack/uvloop/commit/56807922f847ddac231a53d5b03eef70092b987c.patch";
+      hash = "sha256-X5Ob1t/CRy9csw2JrWvwS55G6qTqZhIuGLTy83O03GU=";
+    })
+  ];
+
   postPatch = ''
     rm -rf vendor
 
