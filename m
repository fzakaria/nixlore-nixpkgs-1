From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages in nativeBuildInputs uses wrong architecture when cross-compiling
Date: Mon, 28 Apr 2025 09:14:01 +0000
Message-ID: <305858.c2834556145@nixpkgs.nixlore.dev>
In-Reply-To: <305858@nixpkgs.nixlore.dev>
References: <305858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305858#issuecomment-2834556145
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to cross-compile Klipper, but you also need to apply a patch to prevent it from trying to load a cross-compiled shared library during the build:

```nix
klipper.overrideAttrs {
  nativeBuildInputs = [
    # https://github.com/NixOS/nixpkgs/issues/305858
    (pkgs.buildPackages.python3.withPackages (ps: [ ps.cffi ]))
    pkgs.makeWrapper
  ];
  patches = [ ./klipper-fix-cross-ffi-build.patch ];
};
```

And this is the patch:

```patch
diff --git a/chelper/__init__.py b/chelper/__init__.py
index e4199561..9214de48 100644
--- a/chelper/__init__.py
+++ b/chelper/__init__.py
@@ -269,21 +269,26 @@ pyhelper_logging_callback = None
 def logging_callback(msg):
     logging.error(FFI_main.string(msg))
 
+def build_ffi():
+    srcdir = os.path.dirname(os.path.realpath(__file__))
+    srcfiles = get_abs_files(srcdir, SOURCE_FILES)
+    ofiles = get_abs_files(srcdir, OTHER_FILES)
+    destlib = get_abs_files(srcdir, [DEST_LIB])[0]
+    if check_build_code(srcfiles+ofiles+[__file__], destlib):
+        if check_gcc_option(SSE_FLAGS):
+            cmd = "%s %s %s" % (GCC_CMD, SSE_FLAGS, COMPILE_ARGS)
+        else:
+            cmd = "%s %s" % (GCC_CMD, COMPILE_ARGS)
+        logging.info("Building C code module %s", DEST_LIB)
+        do_build_code(cmd % (destlib, ' '.join(srcfiles)))
+    return destlib
+
+
 # Return the Foreign Function Interface api to the caller
 def get_ffi():
     global FFI_main, FFI_lib, pyhelper_logging_callback
     if FFI_lib is None:
-        srcdir = os.path.dirname(os.path.realpath(__file__))
-        srcfiles = get_abs_files(srcdir, SOURCE_FILES)
-        ofiles = get_abs_files(srcdir, OTHER_FILES)
-        destlib = get_abs_files(srcdir, [DEST_LIB])[0]
-        if check_build_code(srcfiles+ofiles+[__file__], destlib):
-            if check_gcc_option(SSE_FLAGS):
-                cmd = "%s %s %s" % (GCC_CMD, SSE_FLAGS, COMPILE_ARGS)
-            else:
-                cmd = "%s %s" % (GCC_CMD, COMPILE_ARGS)
-            logging.info("Building C code module %s", DEST_LIB)
-            do_build_code(cmd % (destlib, ' '.join(srcfiles)))
+        destlib = build_ffi()
         FFI_main = cffi.FFI()
         for d in defs_all:
             FFI_main.cdef(d)
@@ -317,4 +322,4 @@ def run_hub_ctrl(enable_power):
 
 
 if __name__ == '__main__':
-    get_ffi()
+    build_ffi()
```
