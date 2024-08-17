From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llvmlite: make it statically link to llvm
Date: Sat, 17 Aug 2024 20:48:07 +0000
Message-ID: <335416.c2294981663@nixpkgs.nixlore.dev>
In-Reply-To: <335416@nixpkgs.nixlore.dev>
References: <335416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335416#issuecomment-2294981663
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should make this an option, and cleanup the outdated patching.

```diff
--- a/pkgs/development/python-modules/llvmlite/default.nix
+++ b/pkgs/development/python-modules/llvmlite/default.nix
@@ -5,13 +5,11 @@
   buildPythonPackage,
   isPyPy,
   pythonAtLeast,
-
-  # build-system
   llvm,
+  libxml2,
   setuptools,
-
-  # tests
   python,
+  withStaticLLVM ? true,
 }:
 
 buildPythonPackage rec {
@@ -28,22 +26,16 @@ buildPythonPackage rec {
     hash = "sha256-5QBSRDb28Bui9IOhGofj+c7Rk7J5fNv5nPksEPY/O5o=";
   };
 
-  nativeBuildInputs = [
-    llvm
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  # Disable static linking
-  # https://github.com/numba/llvmlite/issues/93
-  postPatch = ''
-    substituteInPlace ffi/Makefile.linux --replace "-static-libstdc++" ""
+  buildInputs = [ llvm ] ++ lib.optionals withStaticLLVM [ libxml2.dev ];
 
-    substituteInPlace llvmlite/tests/test_binding.py --replace "test_linux" "nope"
-  '';
+  env.LLVM_CONFIG = "${llvm.dev}/bin/llvm-config";
 
-  # Set directory containing llvm-config binary
-  preConfigure = ''
-    export LLVM_CONFIG=${llvm.dev}/bin/llvm-config
+  postPatch = lib.optionalString withStaticLLVM ''
+    substituteInPlace ffi/build.py \
+      --replace-fail 'llvm_config, "--system-libs --libs all"' \
+                     'llvm_config, "--system-libs --libs all --link-static"'
   '';
 
   checkPhase = ''

```

The output size is 2.3M when dynamic linking, but 110M when static linking.
