From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.jaxlib-build: pass pkgs.snappy as snappy-cpp
Date: Mon, 23 Jun 2025 03:21:47 +0000
Message-ID: <419151.patch.28379deacfad@nixpkgs.nixlore.dev>
In-Reply-To: <419151@nixpkgs.nixlore.dev>
References: <419151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419151/commits/28379deacfadc35b7854f821a769fb5d7f64df7b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxlib/default.nix | 9 ++++++---
 pkgs/top-level/python-packages.nix                 | 4 +++-
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index 37030e69f531..6f869268aa52 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -38,7 +38,7 @@
   giflib,
   libjpeg_turbo,
   python,
-  snappy,
+  snappy-cpp,
   zlib,
 
   config,
@@ -254,7 +254,7 @@ let
       pybind11
       scipy
       six
-      snappy
+      snappy-cpp
       zlib
     ] ++ lib.optionals (!effectiveStdenv.hostPlatform.isDarwin) [ nsync ];
 
@@ -470,7 +470,10 @@ buildPythonPackage {
     numpy
     scipy
     six
-    snappy
+  ];
+
+  buildInputs = [
+    snappy-cpp
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 954c54da7583..cf9b1ac4dce5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7182,7 +7182,9 @@ self: super: with self; {
 
   jaxlib-bin = callPackage ../development/python-modules/jaxlib/bin.nix { };
 
-  jaxlib-build = callPackage ../development/python-modules/jaxlib { };
+  jaxlib-build = callPackage ../development/python-modules/jaxlib {
+    snappy-cpp = pkgs.snappy;
+  };
 
   jaxopt = callPackage ../development/python-modules/jaxopt { };
 
