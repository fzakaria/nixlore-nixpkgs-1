From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: use full pathnames in libraries
Date: Fri, 03 Jan 2025 07:55:46 +0000
Message-ID: <370526.c2568815094@nixpkgs.nixlore.dev>
In-Reply-To: <370526@nixpkgs.nixlore.dev>
References: <370526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370526#issuecomment-2568815094
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixfmt would change almost the whole file -- that will effect `git blame`. will let next tree wide fmt get it.

nixfmt
```diff
diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index e7bdcff0287e..89095f20131f 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -205,10 +205,10 @@ originalAttrs:
     postConfigure =
       (originalAttrs.postConfigure or "")
       + ''
-      # Avoid store paths when embedding ./configure flags into gcc.
-      # Mangled arguments are still useful when reporting bugs upstream.
-      sed -e "/TOPLEVEL_CONFIGURE_ARGUMENTS=/ s|$NIX_STORE/[a-z0-9]\{32\}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" -i Makefile
-    '';
+        # Avoid store paths when embedding ./configure flags into gcc.
+        # Mangled arguments are still useful when reporting bugs upstream.
+        sed -e "/TOPLEVEL_CONFIGURE_ARGUMENTS=/ s|$NIX_STORE/[a-z0-9]\{32\}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" -i Makefile
+      '';
 
     preInstall =
       ''
@@ -244,92 +244,94 @@ originalAttrs:
           ln -s lib "''${!outputLib}/''${targetConfig}/lib32"
         '';
 
-    postInstall = ''
-      # Move runtime libraries to lib output.
-      moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.so*" "''${!outputLib}"
-      moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.la"  "''${!outputLib}"
-      moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.dylib" "''${!outputLib}"
-      moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.dll.a" "''${!outputLib}"
-      moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.dll" "''${!outputLib}"
-      moveToOutput "share/gcc-*/python" "''${!outputLib}"
-
-      if [ -z "$enableShared" ]; then
-          moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.a" "''${!outputLib}"
-      fi
+    postInstall =
+      ''
+        # Move runtime libraries to lib output.
+        moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.so*" "''${!outputLib}"
+        moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.la"  "''${!outputLib}"
+        moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.dylib" "''${!outputLib}"
+        moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.dll.a" "''${!outputLib}"
+        moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.dll" "''${!outputLib}"
+        moveToOutput "share/gcc-*/python" "''${!outputLib}"
+
+        if [ -z "$enableShared" ]; then
+            moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.a" "''${!outputLib}"
+        fi
 
-      for i in "''${!outputLib}/''${targetConfig}"/lib/*.{la,py}; do
-          substituteInPlace "$i" --replace "$out" "''${!outputLib}"
-      done
+        for i in "''${!outputLib}/''${targetConfig}"/lib/*.{la,py}; do
+            substituteInPlace "$i" --replace "$out" "''${!outputLib}"
+        done
 
-      if [ -n "$enableMultilib" ]; then
-          moveToOutput "''${targetConfig+$targetConfig/}lib64/lib*.so*" "''${!outputLib}"
-          moveToOutput "''${targetConfig+$targetConfig/}lib64/lib*.la"  "''${!outputLib}"
-          moveToOutput "''${targetConfig+$targetConfig/}lib64/lib*.dylib" "''${!outputLib}"
-          moveToOutput "''${targetConfig+$targetConfig/}lib64/lib*.dll.a" "''${!outputLib}"
-          moveToOutput "''${targetConfig+$targetConfig/}lib64/lib*.dll" "''${!outputLib}"
+        if [ -n "$enableMultilib" ]; then
+            moveToOutput "''${targetConfig+$targetConfig/}lib64/lib*.so*" "''${!outputLib}"
+            moveToOutput "''${targetConfig+$targetConfig/}lib64/lib*.la"  "''${!outputLib}"
+            moveToOutput "''${targetConfig+$targetConfig/}lib64/lib*.dylib" "''${!outputLib}"
+            moveToOutput "''${targetConfig+$targetConfig/}lib64/lib*.dll.a" "''${!outputLib}"
+            moveToOutput "''${targetConfig+$targetConfig/}lib64/lib*.dll" "''${!outputLib}"
 
-          for i in "''${!outputLib}/''${targetConfig}"/lib64/*.{la,py}; do
-              substituteInPlace "$i" --replace "$out" "''${!outputLib}"
-          done
-      fi
-
-      # Remove `fixincl' to prevent a retained dependency on the
-      # previous gcc.
-      rm -rf $out/libexec/gcc/*/*/install-tools
-      rm -rf $out/lib/gcc/*/*/install-tools
-
-      # More dependencies with the previous gcc or some libs (gccbug stores the build command line)
-      rm -rf $out/bin/gccbug
-  ''
-  # remove all LC_RPATH entries and assert that there are no references to
-  # @rpath/xxx. If this fails it means the configure scripts changed and the
-  # substitutions that patch out @rpath in the link step need updating.
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      containsRpath=()
-      for i in "''${!outputLib}"/lib/*; do
-          [[ -f "$i" && ! -L "$i" ]] || continue
-          isMachO "$i" || continue
-          otool -L "$i" | grep -q @rpath && containsRpath+=("$i")
-          for path in $(otool -l "$i" | awk '/\<path\>/{ print $2 }'); do
-              install_name_tool -delete_rpath "$path" "$i" || true
-          done
-      done
-      if ((''${#containsRpath})); then
-          # if this fails '@rpath/libname.dylib' is getting passed to
-          # -install_name for the link step and @rpath needs to be changed to
-          # $lib
-          # print out all @rpaths and error out
-          echo "ERROR: FOUND @RPATH! UPDATE CONFIGURE SUBSTITUTIONS" >&2
-          for i in "''${containsRpath[@]}"; do
-              echo "error: found @rpath in $i" >&2
-              otool -L "$i" | grep @rpath >&2
-          done
-          exit 1
-      fi
-  '' + ''
-      # Get rid of some "fixed" header files
-      rm -rfv $out/lib/gcc/*/*/include-fixed/{root,linux,sys/mount.h,bits/statx.h,pthread.h}
-
-      # Replace hard links for i686-pc-linux-gnu-gcc etc. with symlinks.
-      for i in $out/bin/*-gcc*; do
-          if cmp -s $out/bin/gcc $i; then
-              ln -sfn gcc $i
-          fi
-      done
+            for i in "''${!outputLib}/''${targetConfig}"/lib64/*.{la,py}; do
+                substituteInPlace "$i" --replace "$out" "''${!outputLib}"
+            done
+        fi
 
-      for i in $out/bin/c++ $out/bin/*-c++* $out/bin/*-g++*; do
-          if cmp -s $out/bin/g++ $i; then
-              ln -sfn g++ $i
-          fi
-      done
+        # Remove `fixincl' to prevent a retained dependency on the
+        # previous gcc.
+        rm -rf $out/libexec/gcc/*/*/install-tools
+        rm -rf $out/lib/gcc/*/*/install-tools
 
-      # Two identical man pages are shipped (moving and compressing is done later)
-      for i in "$out"/share/man/man1/*g++.1; do
-          if test -e "$i"; then
-              man_prefix=`echo "$i" | sed "s,.*/\(.*\)g++.1,\1,"`
-              ln -sf "$man_prefix"gcc.1 "$i"
-          fi
-      done
-    '';
+        # More dependencies with the previous gcc or some libs (gccbug stores the build command line)
+        rm -rf $out/bin/gccbug
+      ''
+      # remove all LC_RPATH entries and assert that there are no references to
+      # @rpath/xxx. If this fails it means the configure scripts changed and the
+      # substitutions that patch out @rpath in the link step need updating.
+      + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        containsRpath=()
+        for i in "''${!outputLib}"/lib/*; do
+            [[ -f "$i" && ! -L "$i" ]] || continue
+            isMachO "$i" || continue
+            otool -L "$i" | grep -q @rpath && containsRpath+=("$i")
+            for path in $(otool -l "$i" | awk '/\<path\>/{ print $2 }'); do
+                install_name_tool -delete_rpath "$path" "$i" || true
+            done
+        done
+        if ((''${#containsRpath})); then
+            # if this fails '@rpath/libname.dylib' is getting passed to
+            # -install_name for the link step and @rpath needs to be changed to
+            # $lib
+            # print out all @rpaths and error out
+            echo "ERROR: FOUND @RPATH! UPDATE CONFIGURE SUBSTITUTIONS" >&2
+            for i in "''${containsRpath[@]}"; do
+                echo "error: found @rpath in $i" >&2
+                otool -L "$i" | grep @rpath >&2
+            done
+            exit 1
+        fi
+      ''
+      + ''
+        # Get rid of some "fixed" header files
+        rm -rfv $out/lib/gcc/*/*/include-fixed/{root,linux,sys/mount.h,bits/statx.h,pthread.h}
+
+        # Replace hard links for i686-pc-linux-gnu-gcc etc. with symlinks.
+        for i in $out/bin/*-gcc*; do
+            if cmp -s $out/bin/gcc $i; then
+                ln -sfn gcc $i
+            fi
+        done
+
+        for i in $out/bin/c++ $out/bin/*-c++* $out/bin/*-g++*; do
+            if cmp -s $out/bin/g++ $i; then
+                ln -sfn g++ $i
+            fi
+        done
+
+        # Two identical man pages are shipped (moving and compressing is done later)
+        for i in "$out"/share/man/man1/*g++.1; do
+            if test -e "$i"; then
+                man_prefix=`echo "$i" | sed "s,.*/\(.*\)g++.1,\1,"`
+                ln -sf "$man_prefix"gcc.1 "$i"
+            fi
+        done
+      '';
   }
 ))
```
