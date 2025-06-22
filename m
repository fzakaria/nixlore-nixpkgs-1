From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pycapnp: update to Cython 3
Date: Sun, 22 Jun 2025 01:28:45 +0000
Message-ID: <418891.patch.75e31ca6b237@nixpkgs.nixlore.dev>
In-Reply-To: <418891@nixpkgs.nixlore.dev>
References: <418891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418891/commits/75e31ca6b23700b5d9304c01d16de62be52d419c
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycapnp/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycapnp/default.nix b/pkgs/development/python-modules/pycapnp/default.nix
index 51f36bd86eec..51432b13e9b3 100644
--- a/pkgs/development/python-modules/pycapnp/default.nix
+++ b/pkgs/development/python-modules/pycapnp/default.nix
@@ -2,8 +2,9 @@
   lib,
   buildPythonPackage,
   capnproto,
-  cython_0,
+  cython,
   fetchFromGitHub,
+  fetchpatch2,
   isPy27,
   isPyPy,
   pkgconfig,
@@ -22,8 +23,16 @@ buildPythonPackage rec {
     sha256 = "sha256-SVeBRJMMR1Z8+S+QoiUKGRFGUPS/MlmWLi1qRcGcPoE=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "cython-3.patch";
+      url = "https://github.com/capnproto/pycapnp/pull/334.diff?full_index=1";
+      hash = "sha256-we7v4RaL7c1tePWl+oYfzMHAfnvnpdMkQgVu9YLwC6Y=";
+    })
+  ];
+
   nativeBuildInputs = [
-    cython_0
+    cython
     pkgconfig
   ];
 
