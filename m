From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.conduit[-mpi]: init at 0.9.3
Date: Wed, 19 Mar 2025 23:03:46 +0000
Message-ID: <391333.c2738427080@nixpkgs.nixlore.dev>
In-Reply-To: <391333@nixpkgs.nixlore.dev>
References: <391333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391333#issuecomment-2738427080
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So cmake is finding mpi by looking for `mpicc`, however `strictDeps` is set for python modules by default, leaving it as a loss. So a not so elegant yet working solution is:
```diff
diff --git a/pkgs/development/python-modules/conduit/default.nix b/pkgs/development/python-modules/conduit/default.nix
index 7656a13f8efc..e70d3eaa061f 100644
--- a/pkgs/development/python-modules/conduit/default.nix
+++ b/pkgs/development/python-modules/conduit/default.nix
@@ -5,20 +5,10 @@
   setuptools,
   numpy,
   pip,
-  openmpi,
-
   mpiSupport ? false,
 }:
 let
   conduit = pkgs.conduit.override { inherit mpiSupport; };
-
-  # As cmake is invoked by setup.py, adding openmpi to buildInputs is not enough for it to be found.
-  # It is necessary to explicitly provide openmpi's location through cmake flags.
-  mpi = lib.getDev openmpi;
-  mpiCmakeFlags = lib.concatStringsSep "', '" [
-    (lib.cmakeFeature "MPI_C_COMPILER" (lib.getExe' mpi "mpicc"))
-    (lib.cmakeFeature "MPI_CXX_COMPILER" (lib.getExe' mpi "mpicxx"))
-  ];
 in
 buildPythonPackage {
   inherit (conduit)
@@ -30,19 +20,14 @@ buildPythonPackage {
     ;
   pyproject = true;
 
-  postPatch =
-    ''
-      substituteInPlace setup.py \
-        --replace-fail \
-          "'-j2'" \
-          "f'-j{os.environ.get(\"NIX_BUILD_CORES\")}'"
-    ''
-    + lib.optionalString mpiSupport ''
-      substituteInPlace setup.py \
-        --replace-fail \
-          "cmake_args = [" \
-          "cmake_args = ['${mpiCmakeFlags}', "
-    '';
+  strictDeps = false;
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        "'-j2'" \
+        "f'-j{os.environ.get(\"NIX_BUILD_CORES\")}'"
+  '';
 
   dontUseCmakeConfigure = true;
 ```
