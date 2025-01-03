From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: use full pathnames in libraries
Date: Fri, 03 Jan 2025 07:44:07 +0000
Message-ID: <370526.patch.ae4be3c48bcd@nixpkgs.nixlore.dev>
In-Reply-To: <370526@nixpkgs.nixlore.dev>
References: <370526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370526/commits/ae4be3c48bcdc193f11bc3f992a41ad1eda4b948
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/builder.nix          | 38 ++++++++++++++-----
 pkgs/development/compilers/gcc/default.nix    | 28 ++++++++++----
 2 files changed, 49 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index ce6041c97409..e7bdcff0287e 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -202,7 +202,9 @@ originalAttrs:
         configureScript=../$sourceRoot/configure
       '';
 
-    postConfigure = ''
+    postConfigure =
+      (originalAttrs.postConfigure or "")
+      + ''
       # Avoid store paths when embedding ./configure flags into gcc.
       # Mangled arguments are still useful when reporting bugs upstream.
       sed -e "/TOPLEVEL_CONFIGURE_ARGUMENTS=/ s|$NIX_STORE/[a-z0-9]\{32\}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" -i Makefile
@@ -278,17 +280,33 @@ originalAttrs:
 
       # More dependencies with the previous gcc or some libs (gccbug stores the build command line)
       rm -rf $out/bin/gccbug
-
-      if type "install_name_tool"; then
-          for i in "''${!outputLib}"/lib/*.*.dylib "''${!outputLib}"/lib/*.so.[0-9]; do
-              install_name_tool -id "$i" "$i" || true
-              for old_path in $(otool -L "$i" | grep "$out" | awk '{print $1}'); do
-                new_path=`echo "$old_path" | sed "s,$out,''${!outputLib},"`
-                install_name_tool -change "$old_path" "$new_path" "$i" || true
-              done
+  ''
+  # remove all LC_RPATH entries and assert that there are no references to
+  # @rpath/xxx. If this fails it means the configure scripts changed and the
+  # substitutions that patch out @rpath in the link step need updating.
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      containsRpath=()
+      for i in "''${!outputLib}"/lib/*; do
+          [[ -f "$i" && ! -L "$i" ]] || continue
+          isMachO "$i" || continue
+          otool -L "$i" | grep -q @rpath && containsRpath+=("$i")
+          for path in $(otool -l "$i" | awk '/\<path\>/{ print $2 }'); do
+              install_name_tool -delete_rpath "$path" "$i" || true
           done
+      done
+      if ((''${#containsRpath})); then
+          # if this fails '@rpath/libname.dylib' is getting passed to
+          # -install_name for the link step and @rpath needs to be changed to
+          # $lib
+          # print out all @rpaths and error out
+          echo "ERROR: FOUND @RPATH! UPDATE CONFIGURE SUBSTITUTIONS" >&2
+          for i in "''${containsRpath[@]}"; do
+              echo "error: found @rpath in $i" >&2
+              otool -L "$i" | grep @rpath >&2
+          done
+          exit 1
       fi
-
+  '' + ''
       # Get rid of some "fixed" header files
       rm -rfv $out/lib/gcc/*/*/include-fixed/{root,linux,sys/mount.h,bits/statx.h,pthread.h}
 
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 91d27aba7e2b..68271d4711ca 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -235,13 +235,15 @@ pipe ((callFile ./common/builder.nix {}) ({
   # insert into default search paths.
   + optionalString hostPlatform.isDarwin ''
     substituteInPlace gcc/config/darwin-c.c${optionalString atLeast12 "c"} \
-      --replace 'if (stdinc)' 'if (0)'
-
-    substituteInPlace libgcc/config/t-slibgcc-darwin \
-      --replace "-install_name @shlib_slibdir@/\$(SHLIB_INSTALL_NAME)" "-install_name ''${!outputLib}/lib/\$(SHLIB_INSTALL_NAME)"
-
-    substituteInPlace libgfortran/configure \
-      --replace "-install_name \\\$rpath/\\\$soname" "-install_name ''${!outputLib}/lib/\\\$soname"
+      --replace-fail 'if (stdinc)' 'if (0)'
+
+    for c in $(find . -name '*.m4' | xargs grep -l "'@rpath/\\\\\$soname'" || true)
+    do
+      # see also pattern in preConfigure
+      substituteInPlace $c \
+        --replace-fail "'\\\$rpath/\\\$soname'" "''\'''${!outputLib}/lib/\\\$soname'" \
+        --replace-fail "'@rpath/\\\$soname'" "''\'''${!outputLib}/lib/\\\$soname'"
+    done
   ''
   + (
     optionalString (targetPlatform != hostPlatform || stdenv.cc.libc != null)
@@ -280,6 +282,18 @@ pipe ((callFile ./common/builder.nix {}) ({
 
   preConfigure = (callFile ./common/pre-configure.nix { }) + optionalString atLeast10 ''
     ln -sf ${libxcrypt}/include/crypt.h libsanitizer/sanitizer_common/crypt.h
+  ''
+  + optionalString hostPlatform.isDarwin ''
+    for c in $(find . -name configure | xargs grep -l "'@rpath/\\\\\$soname'" || true)
+    do
+      # see also pattern in postPatch
+      substituteInPlace $c \
+        --replace-fail "'\\\$rpath/\\\$soname'" "''\'''${!outputLib}/lib/\\\$soname'" \
+        --replace-fail "'@rpath/\\\$soname'" "''\'''${!outputLib}/lib/\\\$soname'"
+    done
+    substituteInPlace libgcc/config/t-darwin-rpath \
+      --replace-fail "@rpath" "''\'''${!outputLib}/lib'"
+
   '';
 
   dontDisableStatic = true;
