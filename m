From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] rhino: move to by-name
Date: Sun, 03 Nov 2024 00:46:46 +0000
Message-ID: <353254.patch.b5a0fc3547db@nixpkgs.nixlore.dev>
In-Reply-To: <353254@nixpkgs.nixlore.dev>
References: <353254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353254/commits/b5a0fc3547db1a222f44a213b391c4f6574e2307
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhino/gcj-type-mismatch.patch | 103 ++++++++++++++++++
 pkgs/by-name/rh/rhino/package.nix             |  71 ++++++++++++
 .../libraries/java/rhino/default.nix          |  71 ------------
 .../java/rhino/gcj-type-mismatch.patch        | 103 ------------------
 pkgs/top-level/all-packages.nix               |   5 -
 5 files changed, 174 insertions(+), 179 deletions(-)
 create mode 100644 pkgs/by-name/rh/rhino/gcj-type-mismatch.patch
 create mode 100644 pkgs/by-name/rh/rhino/package.nix
 delete mode 100644 pkgs/development/libraries/java/rhino/default.nix
 delete mode 100644 pkgs/development/libraries/java/rhino/gcj-type-mismatch.patch

diff --git a/pkgs/by-name/rh/rhino/gcj-type-mismatch.patch b/pkgs/by-name/rh/rhino/gcj-type-mismatch.patch
new file mode 100644
index 000000000000..dac7b209069a
--- /dev/null
+++ b/pkgs/by-name/rh/rhino/gcj-type-mismatch.patch
@@ -0,0 +1,103 @@
+Work around GCJ bug #35410:
+http://gcc.gnu.org/bugzilla/show_bug.cgi?id=35410 .
+
+diff --git a/src/org/mozilla/javascript/Arguments.java b/src/org/mozilla/javascript/Arguments.java
+index d914294..d658f12 100644
+--- a/src/org/mozilla/javascript/Arguments.java
++++ b/src/org/mozilla/javascript/Arguments.java
+@@ -144,7 +144,7 @@ final class Arguments extends IdScriptableObject
+                 synchronized (this) {
+                     if (args[index] != NOT_FOUND) {
+                         if (args == activation.originalArgs) {
+-                            args = args.clone();
++                            args = (Object[]) args.clone();
+                         }
+                         args[index] = value;
+                         return;
+@@ -162,7 +162,7 @@ final class Arguments extends IdScriptableObject
+             synchronized (this) {
+                 if (args[index] != NOT_FOUND) {
+                     if (args == activation.originalArgs) {
+-                        args = args.clone();
++                        args = (Object[]) args.clone();
+                     }
+                     args[index] = NOT_FOUND;
+                     return;
+diff --git a/src/org/mozilla/javascript/FunctionObject.java b/src/org/mozilla/javascript/FunctionObject.java
+index 1d6c752..3adc100 100644
+--- a/src/org/mozilla/javascript/FunctionObject.java
++++ b/src/org/mozilla/javascript/FunctionObject.java
+@@ -455,7 +455,7 @@ public class FunctionObject extends BaseFunction
+                     Object converted = convertArg(cx, scope, arg, typeTags[i]);
+                     if (arg != converted) {
+                         if (invokeArgs == args) {
+-                            invokeArgs = args.clone();
++                            invokeArgs = (Object[]) args.clone();
+                         }
+                         invokeArgs[i] = converted;
+                     }
+diff --git a/src/org/mozilla/javascript/Interpreter.java b/src/org/mozilla/javascript/Interpreter.java
+index f7f544d..e125e2f 100644
+--- a/src/org/mozilla/javascript/Interpreter.java
++++ b/src/org/mozilla/javascript/Interpreter.java
+@@ -285,9 +285,9 @@ public class Interpreter implements Evaluator
+             // clone stack but keep varSource to point to values
+             // from this frame to share variables.
+ 
+-            copy.stack = stack.clone();
+-            copy.stackAttributes = stackAttributes.clone();
+-            copy.sDbl = sDbl.clone();
++            copy.stack = (Object[]) stack.clone();
++            copy.stackAttributes = (int[]) stackAttributes.clone();
++            copy.sDbl = (double[]) sDbl.clone();
+ 
+             copy.frozen = false;
+             return copy;
+diff --git a/src/org/mozilla/javascript/NativeJavaClass.java b/src/org/mozilla/javascript/NativeJavaClass.java
+index f72f9e7..25c6757 100644
+--- a/src/org/mozilla/javascript/NativeJavaClass.java
++++ b/src/org/mozilla/javascript/NativeJavaClass.java
+@@ -271,7 +271,7 @@ public class NativeJavaClass extends NativeJavaObject implements Function
+                 Object x = Context.jsToJava(arg, argTypes[i]);
+                 if (x != arg) {
+                     if (args == origArgs) {
+-                        args = origArgs.clone();
++                        args = (Object[]) origArgs.clone();
+                     }
+                     args[i] = x;
+                 }
+diff --git a/src/org/mozilla/javascript/NativeJavaMethod.java b/src/org/mozilla/javascript/NativeJavaMethod.java
+index b6eaf8b..dc699a0 100644
+--- a/src/org/mozilla/javascript/NativeJavaMethod.java
++++ b/src/org/mozilla/javascript/NativeJavaMethod.java
+@@ -213,7 +213,7 @@ public class NativeJavaMethod extends BaseFunction
+                 Object coerced = Context.jsToJava(arg, argTypes[i]);
+                 if (coerced != arg) {
+                     if (origArgs == args) {
+-                        args = args.clone();
++                        args = (Object[]) args.clone();
+                     }
+                     args[i] = coerced;
+                 }
+diff --git a/src/org/mozilla/javascript/regexp/NativeRegExp.java b/src/org/mozilla/javascript/regexp/NativeRegExp.java
+index 0bae489..f7124bf 100644
+--- a/src/org/mozilla/javascript/regexp/NativeRegExp.java
++++ b/src/org/mozilla/javascript/regexp/NativeRegExp.java
+@@ -2168,7 +2168,7 @@ System.out.println("Testing at " + gData.cp + ", op = " + op);
+                     // XXX: If backTrackData will no longer be used, then
+                     // there is no need to clone backTrackData.parens
+                     if (backTrackData.parens != null) {
+-                        gData.parens = backTrackData.parens.clone();
++                        gData.parens = (long[]) backTrackData.parens.clone();
+                     }
+ 
+                     gData.cp = backTrackData.cp;
+@@ -2708,7 +2708,7 @@ class REBackTrackData {
+         continuation_pc = pc;
+         lastParen = gData.lastParen;
+         if (gData.parens != null) {
+-            parens = gData.parens.clone();
++            parens = (long[]) gData.parens.clone();
+         }
+         cp = gData.cp;
+         stateStackTop = gData.stateStackTop;
diff --git a/pkgs/by-name/rh/rhino/package.nix b/pkgs/by-name/rh/rhino/package.nix
new file mode 100644
index 000000000000..e1e8d1591970
--- /dev/null
+++ b/pkgs/by-name/rh/rhino/package.nix
@@ -0,0 +1,71 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+  unzip,
+  ant,
+  jre8,
+  jre,
+}:
+
+let
+  xbeans = fetchurl {
+    url = "http://archive.apache.org/dist/xmlbeans/binaries/xmlbeans-2.2.0.zip";
+    sha256 = "1pb08d9j81d0wz5wj31idz198iwhqb7mch872n08jh1354rjlqwk";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "rhino";
+  version = "1.7R2";
+
+  src = fetchurl {
+    url = "mirror://mozilla/js/rhino1_7R2.zip";
+    sha256 = "1p32hkghi6bkc3cf2dcqyaw5cjj7403mykcp0fy8f5bsnv0pszv7";
+  };
+
+  patches = [ ./gcj-type-mismatch.patch ];
+
+  hardeningDisable = [
+    "fortify"
+    "format"
+  ];
+
+  preConfigure = ''
+    find -name \*.jar -or -name \*.class -exec rm -v {} \;
+
+    # The build process tries to download it by itself.
+    mkdir -p "build/tmp-xbean"
+    ln -sv "${xbeans}" "build/tmp-xbean/xbean.zip"
+  '';
+
+  nativeBuildInputs = [ unzip ];
+  buildInputs = [
+    ant
+    jre8
+    jre
+  ];
+
+  buildPhase = "ant jar";
+  doCheck = false;
+
+  # FIXME: Install javadoc as well.
+  installPhase = ''
+    mkdir -p "$out/share/java"
+    cp -v *.jar "$out/share/java"
+  '';
+
+  meta = with lib; {
+    description = "Implementation of JavaScript written in Java";
+    longDescription = ''
+      Rhino is an open-source implementation of JavaScript written
+      entirely in Java.  It is typically embedded into Java applications
+      to provide scripting to end users.
+    '';
+    homepage = "http://www.mozilla.org/rhino/";
+    license = with licenses; [
+      mpl11 # or
+      gpl2Plus
+    ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/development/libraries/java/rhino/default.nix b/pkgs/development/libraries/java/rhino/default.nix
deleted file mode 100644
index 0945da7fc168..000000000000
--- a/pkgs/development/libraries/java/rhino/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  unzip,
-  ant,
-  javac,
-  jvm,
-}:
-
-let
-  xbeans = fetchurl {
-    url = "http://archive.apache.org/dist/xmlbeans/binaries/xmlbeans-2.2.0.zip";
-    sha256 = "1pb08d9j81d0wz5wj31idz198iwhqb7mch872n08jh1354rjlqwk";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "rhino";
-  version = "1.7R2";
-
-  src = fetchurl {
-    url = "mirror://mozilla/js/rhino1_7R2.zip";
-    sha256 = "1p32hkghi6bkc3cf2dcqyaw5cjj7403mykcp0fy8f5bsnv0pszv7";
-  };
-
-  patches = [ ./gcj-type-mismatch.patch ];
-
-  hardeningDisable = [
-    "fortify"
-    "format"
-  ];
-
-  preConfigure = ''
-    find -name \*.jar -or -name \*.class -exec rm -v {} \;
-
-    # The build process tries to download it by itself.
-    mkdir -p "build/tmp-xbean"
-    ln -sv "${xbeans}" "build/tmp-xbean/xbean.zip"
-  '';
-
-  nativeBuildInputs = [ unzip ];
-  buildInputs = [
-    ant
-    javac
-    jvm
-  ];
-
-  buildPhase = "ant jar";
-  doCheck = false;
-
-  # FIXME: Install javadoc as well.
-  installPhase = ''
-    mkdir -p "$out/share/java"
-    cp -v *.jar "$out/share/java"
-  '';
-
-  meta = with lib; {
-    description = "Implementation of JavaScript written in Java";
-    longDescription = ''
-      Rhino is an open-source implementation of JavaScript written
-      entirely in Java.  It is typically embedded into Java applications
-      to provide scripting to end users.
-    '';
-    homepage = "http://www.mozilla.org/rhino/";
-    license = with licenses; [
-      mpl11 # or
-      gpl2Plus
-    ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/development/libraries/java/rhino/gcj-type-mismatch.patch b/pkgs/development/libraries/java/rhino/gcj-type-mismatch.patch
deleted file mode 100644
index dac7b209069a..000000000000
--- a/pkgs/development/libraries/java/rhino/gcj-type-mismatch.patch
+++ /dev/null
@@ -1,103 +0,0 @@
-Work around GCJ bug #35410:
-http://gcc.gnu.org/bugzilla/show_bug.cgi?id=35410 .
-
-diff --git a/src/org/mozilla/javascript/Arguments.java b/src/org/mozilla/javascript/Arguments.java
-index d914294..d658f12 100644
---- a/src/org/mozilla/javascript/Arguments.java
-+++ b/src/org/mozilla/javascript/Arguments.java
-@@ -144,7 +144,7 @@ final class Arguments extends IdScriptableObject
-                 synchronized (this) {
-                     if (args[index] != NOT_FOUND) {
-                         if (args == activation.originalArgs) {
--                            args = args.clone();
-+                            args = (Object[]) args.clone();
-                         }
-                         args[index] = value;
-                         return;
-@@ -162,7 +162,7 @@ final class Arguments extends IdScriptableObject
-             synchronized (this) {
-                 if (args[index] != NOT_FOUND) {
-                     if (args == activation.originalArgs) {
--                        args = args.clone();
-+                        args = (Object[]) args.clone();
-                     }
-                     args[index] = NOT_FOUND;
-                     return;
-diff --git a/src/org/mozilla/javascript/FunctionObject.java b/src/org/mozilla/javascript/FunctionObject.java
-index 1d6c752..3adc100 100644
---- a/src/org/mozilla/javascript/FunctionObject.java
-+++ b/src/org/mozilla/javascript/FunctionObject.java
-@@ -455,7 +455,7 @@ public class FunctionObject extends BaseFunction
-                     Object converted = convertArg(cx, scope, arg, typeTags[i]);
-                     if (arg != converted) {
-                         if (invokeArgs == args) {
--                            invokeArgs = args.clone();
-+                            invokeArgs = (Object[]) args.clone();
-                         }
-                         invokeArgs[i] = converted;
-                     }
-diff --git a/src/org/mozilla/javascript/Interpreter.java b/src/org/mozilla/javascript/Interpreter.java
-index f7f544d..e125e2f 100644
---- a/src/org/mozilla/javascript/Interpreter.java
-+++ b/src/org/mozilla/javascript/Interpreter.java
-@@ -285,9 +285,9 @@ public class Interpreter implements Evaluator
-             // clone stack but keep varSource to point to values
-             // from this frame to share variables.
- 
--            copy.stack = stack.clone();
--            copy.stackAttributes = stackAttributes.clone();
--            copy.sDbl = sDbl.clone();
-+            copy.stack = (Object[]) stack.clone();
-+            copy.stackAttributes = (int[]) stackAttributes.clone();
-+            copy.sDbl = (double[]) sDbl.clone();
- 
-             copy.frozen = false;
-             return copy;
-diff --git a/src/org/mozilla/javascript/NativeJavaClass.java b/src/org/mozilla/javascript/NativeJavaClass.java
-index f72f9e7..25c6757 100644
---- a/src/org/mozilla/javascript/NativeJavaClass.java
-+++ b/src/org/mozilla/javascript/NativeJavaClass.java
-@@ -271,7 +271,7 @@ public class NativeJavaClass extends NativeJavaObject implements Function
-                 Object x = Context.jsToJava(arg, argTypes[i]);
-                 if (x != arg) {
-                     if (args == origArgs) {
--                        args = origArgs.clone();
-+                        args = (Object[]) origArgs.clone();
-                     }
-                     args[i] = x;
-                 }
-diff --git a/src/org/mozilla/javascript/NativeJavaMethod.java b/src/org/mozilla/javascript/NativeJavaMethod.java
-index b6eaf8b..dc699a0 100644
---- a/src/org/mozilla/javascript/NativeJavaMethod.java
-+++ b/src/org/mozilla/javascript/NativeJavaMethod.java
-@@ -213,7 +213,7 @@ public class NativeJavaMethod extends BaseFunction
-                 Object coerced = Context.jsToJava(arg, argTypes[i]);
-                 if (coerced != arg) {
-                     if (origArgs == args) {
--                        args = args.clone();
-+                        args = (Object[]) args.clone();
-                     }
-                     args[i] = coerced;
-                 }
-diff --git a/src/org/mozilla/javascript/regexp/NativeRegExp.java b/src/org/mozilla/javascript/regexp/NativeRegExp.java
-index 0bae489..f7124bf 100644
---- a/src/org/mozilla/javascript/regexp/NativeRegExp.java
-+++ b/src/org/mozilla/javascript/regexp/NativeRegExp.java
-@@ -2168,7 +2168,7 @@ System.out.println("Testing at " + gData.cp + ", op = " + op);
-                     // XXX: If backTrackData will no longer be used, then
-                     // there is no need to clone backTrackData.parens
-                     if (backTrackData.parens != null) {
--                        gData.parens = backTrackData.parens.clone();
-+                        gData.parens = (long[]) backTrackData.parens.clone();
-                     }
- 
-                     gData.cp = backTrackData.cp;
-@@ -2708,7 +2708,7 @@ class REBackTrackData {
-         continuation_pc = pc;
-         lastParen = gData.lastParen;
-         if (gData.parens != null) {
--            parens = gData.parens.clone();
-+            parens = (long[]) gData.parens.clone();
-         }
-         cp = gData.cp;
-         stateStackTop = gData.stateStackTop;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38019396a035..1d18f1993f71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10955,11 +10955,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  rhino = callPackage ../development/libraries/java/rhino {
-    javac = jdk8;
-    jvm = jre8;
-  };
-
   rocksdb_8_11 = rocksdb.overrideAttrs rec {
     pname = "rocksdb";
     version = "8.11.4";
