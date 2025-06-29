From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libredirect: use `meta.badPlatforms` to report unsupported uses
Date: Sun, 29 Jun 2025 23:09:53 +0000
Message-ID: <421134.patch.3b218808009b@nixpkgs.nixlore.dev>
In-Reply-To: <421134@nixpkgs.nixlore.dev>
References: <421134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421134/commits/3b218808009b3e6d3d6e1fb40c383882bc4fc3cd
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see <https://github.com/NixOS/nixpkgs/pull/420469> for context.

many users of `libredirect` are already gated, in such a way that
`libredirect` is evaluated, but not built/used.

`meta.badPlatforms` will still alert on unsupported uses, but provides
an escape hatch by which to bypass the enforcement
(`NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`) as packagers work out more
longterm solutions.
---
 pkgs/by-name/li/libredirect/package.nix | 241 ++++++++++++------------
 1 file changed, 119 insertions(+), 122 deletions(-)

diff --git a/pkgs/by-name/li/libredirect/package.nix b/pkgs/by-name/li/libredirect/package.nix
index d700a9afca70..e3d7ba8f1316 100644
--- a/pkgs/by-name/li/libredirect/package.nix
+++ b/pkgs/by-name/li/libredirect/package.nix
@@ -6,136 +6,133 @@
   coreutils,
 }:
 
-if stdenv.hostPlatform.isStatic then
-  throw ''
-    libredirect is not available on static builds.
-
-    Please fix your derivation to not depend on libredirect on static
-    builds, using something like following:
-
-      nativeBuildInputs =
-        lib.optional (!stdenv.buildPlatform.isStatic) libredirect;
-
-    and disable tests as necessary, although fixing tests to work without
-    libredirect is even better.
-
-    libredirect uses LD_PRELOAD feature of dynamic loader and does not
-    work on static builds where dynamic loader is not used.
-  ''
-else
-  stdenv.mkDerivation {
-    pname = "libredirect";
-    version = "0";
-
-    unpackPhase = ''
-      cp ${./libredirect.c} libredirect.c
-      cp ${./test.c} test.c
-    '';
-
-    outputs = [
-      "out"
-      "hook"
-    ];
-
-    libName = "libredirect" + stdenv.hostPlatform.extensions.sharedLibrary;
-
-    buildPhase = ''
-      runHook preBuild
-
+stdenv.mkDerivation {
+  pname = "libredirect";
+  version = "0";
+
+  unpackPhase = ''
+    cp ${./libredirect.c} libredirect.c
+    cp ${./test.c} test.c
+  '';
+
+  outputs = [
+    "out"
+    "hook"
+  ];
+
+  env.libName = "libredirect${stdenv.hostPlatform.extensions.sharedLibrary or ""}";
+
+  buildPhase = ''
+    runHook preBuild
+
+    ${
+      if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
+        ''
+          # We need the unwrapped binutils and clang:
+          # We also want to build a fat library with x86_64, arm64, arm64e in there.
+          # Because we use the unwrapped tools, we need to provide -isystem for headers
+          # and the library search directory for libdl.
+          # We can't build this on x86_64, because the libSystem we point to doesn't
+          # like arm64(e).
+          PATH=${bintools-unwrapped}/bin:${llvmPackages.clang-unwrapped}/bin:$PATH \
+            clang -arch x86_64 -arch arm64 -arch arm64e \
+            -isystem "$SDKROOT/usr/include" \
+            -isystem ${lib.getLib llvmPackages.libclang}/lib/clang/*/include \
+            "-L$SDKROOT/usr/lib" \
+            -Wl,-install_name,$out/lib/$libName \
+            -Wall -std=c99 -O3 -fPIC libredirect.c \
+            -shared -o "$libName"
+        ''
+      else if stdenv.hostPlatform.isDarwin then
+        ''
+          $CC -Wall -std=c99 -O3 -fPIC libredirect.c \
+            -Wl,-install_name,$out/lib/$libName \
+            -shared -o "$libName"
+        ''
+      else
+        ''
+          $CC -Wall -std=c99 -O3 -fPIC libredirect.c \
+            -shared -o "$libName"
+        ''
+    }
+
+    if [ -n "$doInstallCheck" ]; then
+      $CC -Wall -std=c99 \
+        ${lib.optionalString (!stdenv.hostPlatform.isDarwin) "-D_GNU_SOURCE"} \
+        -O3 test.c -o test
+    fi
+
+    runHook postBuild
+  '';
+
+  # We want to retain debugging info to be able to use GDB on libredirect.so
+  # to more easily investigate which function overrides are missing or why
+  # existing ones do not have the intended effect.
+  dontStrip = true;
+
+  installPhase =
+    ''
+      runHook preInstall
+
+      install -vD "$libName" "$out/lib/$libName"
+
+    ''
+    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+      # dylib will be rejected unless dylib rpath gets explicitly set
+      install_name_tool \
+        -change $libName $out/lib/$libName \
+        $out/lib/$libName
+    ''
+    + ''
+      # Provide a setup hook that injects our library into every process.
+      mkdir -p "$hook/nix-support"
+      cat <<SETUP_HOOK > "$hook/nix-support/setup-hook"
+      echo "Setting up libredirect"
       ${
-        if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
+        if stdenv.hostPlatform.isDarwin then
           ''
-            # We need the unwrapped binutils and clang:
-            # We also want to build a fat library with x86_64, arm64, arm64e in there.
-            # Because we use the unwrapped tools, we need to provide -isystem for headers
-            # and the library search directory for libdl.
-            # We can't build this on x86_64, because the libSystem we point to doesn't
-            # like arm64(e).
-            PATH=${bintools-unwrapped}/bin:${llvmPackages.clang-unwrapped}/bin:$PATH \
-              clang -arch x86_64 -arch arm64 -arch arm64e \
-              -isystem "$SDKROOT/usr/include" \
-              -isystem ${lib.getLib llvmPackages.libclang}/lib/clang/*/include \
-              "-L$SDKROOT/usr/lib" \
-              -Wl,-install_name,$out/lib/$libName \
-              -Wall -std=c99 -O3 -fPIC libredirect.c \
-              -shared -o "$libName"
-          ''
-        else if stdenv.hostPlatform.isDarwin then
-          ''
-            $CC -Wall -std=c99 -O3 -fPIC libredirect.c \
-              -Wl,-install_name,$out/lib/$libName \
-              -shared -o "$libName"
+            export DYLD_INSERT_LIBRARIES="$out/lib/$libName"
           ''
         else
           ''
-            $CC -Wall -std=c99 -O3 -fPIC libredirect.c \
-              -shared -o "$libName"
+            export LD_PRELOAD="$out/lib/$libName"
           ''
       }
+      SETUP_HOOK
 
-      if [ -n "$doInstallCheck" ]; then
-        $CC -Wall -std=c99 \
-          ${lib.optionalString (!stdenv.hostPlatform.isDarwin) "-D_GNU_SOURCE"} \
-          -O3 test.c -o test
-      fi
-
-      runHook postBuild
+      runHook postInstall
     '';
 
-    # We want to retain debugging info to be able to use GDB on libredirect.so
-    # to more easily investigate which function overrides are missing or why
-    # existing ones do not have the intended effect.
-    dontStrip = true;
-
-    installPhase =
-      ''
-        runHook preInstall
-
-        install -vD "$libName" "$out/lib/$libName"
-
-      ''
-      + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
-        # dylib will be rejected unless dylib rpath gets explicitly set
-        install_name_tool \
-          -change $libName $out/lib/$libName \
-          $out/lib/$libName
-      ''
-      + ''
-        # Provide a setup hook that injects our library into every process.
-        mkdir -p "$hook/nix-support"
-        cat <<SETUP_HOOK > "$hook/nix-support/setup-hook"
-        echo "Setting up libredirect"
-        ${
-          if stdenv.hostPlatform.isDarwin then
-            ''
-              export DYLD_INSERT_LIBRARIES="$out/lib/$libName"
-            ''
-          else
-            ''
-              export LD_PRELOAD="$out/lib/$libName"
-            ''
-        }
-        SETUP_HOOK
-
-        runHook postInstall
-      '';
-
-    doInstallCheck = true;
-
-    installCheckPhase = ''
-      (
-        source "$hook/nix-support/setup-hook"
-        NIX_REDIRECTS="/foo/bar/test=${coreutils}/bin/true:/bar/baz=$(mktemp -d)" ./test
-      )
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    (
+      source "$hook/nix-support/setup-hook"
+      NIX_REDIRECTS="/foo/bar/test=${coreutils}/bin/true:/bar/baz=$(mktemp -d)" ./test
+    )
+  '';
+
+  meta = with lib; {
+    platforms = platforms.unix;
+    # libredirect uses LD_PRELOAD feature of dynamic loader and does not
+    # work on static builds where dynamic loader is not used.
+    #
+    # libredirect users should make their use conditional on availability:
+    #
+    #   nativeBuildInputs = lib.optional (
+    #     lib.meta.availableOn stdenv.hostPlatform libredirect
+    #   ) libredirect;
+    #
+    # and disable tests as necessary, although fixing tests to work without
+    # libredirect is even better. Tools which work with Linux namespaces, such
+    # as `unshare` offer similar (but not identical) functionality.
+    #
+    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
+    description = "LD_PRELOAD library to intercept and rewrite the paths in glibc calls";
+    longDescription = ''
+      libredirect is an LD_PRELOAD library to intercept and rewrite the paths in
+      glibc calls based on the value of $NIX_REDIRECTS, a colon-separated list
+      of path prefixes to be rewritten, e.g. "/src=/dst:/usr/=/nix/store/".
     '';
-
-    meta = with lib; {
-      platforms = platforms.unix;
-      description = "LD_PRELOAD library to intercept and rewrite the paths in glibc calls";
-      longDescription = ''
-        libredirect is an LD_PRELOAD library to intercept and rewrite the paths in
-        glibc calls based on the value of $NIX_REDIRECTS, a colon-separated list
-        of path prefixes to be rewritten, e.g. "/src=/dst:/usr/=/nix/store/".
-      '';
-    };
-  }
+  };
+}
