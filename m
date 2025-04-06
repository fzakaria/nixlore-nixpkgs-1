From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] u-config: wrap with pkg-config-wrapper
Date: Sun, 06 Apr 2025 18:23:16 +0000
Message-ID: <396618.patch.94e16086add9@nixpkgs.nixlore.dev>
In-Reply-To: <396618@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618/commits/94e16086add966b5f401f6bc87b051030102654c
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/u-/u-config-unwrapped/package.nix | 166 ++++++++++++++++++
 pkgs/by-name/u-/u-config/package.nix          | 166 ------------------
 pkgs/top-level/all-packages.nix               |   4 +
 3 files changed, 170 insertions(+), 166 deletions(-)
 create mode 100644 pkgs/by-name/u-/u-config-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/u-/u-config/package.nix

diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
new file mode 100644
index 000000000000..580e7e0b9adf
--- /dev/null
+++ b/pkgs/by-name/u-/u-config-unwrapped/package.nix
@@ -0,0 +1,166 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  noLibc ? stdenv.hostPlatform.isx86 && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isMinGW),
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    inherit (lib) optionals escapeShellArgs;
+    inherit (stdenv) hostPlatform;
+
+    exe = hostPlatform.extensions.executable;
+    binary = finalAttrs.meta.mainProgram + exe;
+
+    platform =
+      if noLibc then
+        (
+          with hostPlatform;
+          if isLinux && isx86_32 then
+            "linux_i686"
+          else if isLinux && isx86_64 then
+            "linux_amd64"
+          else if isMinGW then
+            "win32"
+          else
+            lib.warn "unsupported system ${system} for libc‐free version, falling back to generic" "generic"
+        )
+      else
+        "generic";
+
+    cppflags = lib.mapAttrsToList (name: value: "-D${name}=\"${value}\"") {
+      # set these to empty strings as there are no central directories for
+      # pkg-config modules, header files or libraries
+      PKG_CONFIG_PREFIX = "";
+      PKG_CONFIG_LIBDIR = "";
+      PKG_CONFIG_SYSTEM_INCLUDE_PATH = "";
+      PKG_CONFIG_SYSTEM_LIBRARY_PATH = "";
+    };
+
+    cflags = optionals noLibc (
+      [
+        # expose memset and memcpy in libmemory.c
+        "-DMEMSET"
+        "-DMEMCPY"
+
+        "-fno-builtin"
+        "-fno-asynchronous-unwind-tables"
+        "-Wl,--gc-sections"
+      ]
+      ++ (
+        if hostPlatform.isMinGW then
+          [
+            "-nostartfiles"
+          ]
+        else
+          [
+            "-nostdlib"
+            "-static"
+          ]
+      )
+    );
+
+    libs = optionals noLibc (
+      [ finalAttrs.libmemory ]
+      ++ optionals hostPlatform.isMinGW [
+        "-lkernel32"
+      ]
+    );
+  in
+  {
+    pname = "u-config";
+    version = "0.33.3";
+
+    outputs = [
+      "out"
+      "man"
+    ];
+
+    # fetch using fetchurl to permit use during bootstrap
+    src = fetchurl {
+      url = "https://github.com/skeeto/u-config/releases/download/v${finalAttrs.version}/u-config-${finalAttrs.version}.tar.gz";
+      hash = "sha256-wtSGgU99/UJ06Ww5+tmorhBx70It+cvfp2EO8fCH9ew=";
+    };
+
+    # provides memset and memcpy for libc‐free versions
+    libmemory = fetchurl {
+      url = "https://raw.githubusercontent.com/skeeto/w64devkit/cbb4c3f0df7e1412559fde793006b14b5d60b21c/src/libmemory.c";
+      hash = "sha256-7hkgWNsFpMk3x+cdOs7UgwOE8NvR8QM/q6izNHNYEjc=";
+    };
+
+    # u-config does not provide its own pkg.m4
+    pkgM4 = fetchurl {
+      url = "https://raw.githubusercontent.com/pkgconf/pkgconf/1d37e711cefe83e6b5393b424af4c94da4e7e9d3/pkg.m4";
+      hash = "sha256-B/kN59rXR4I0wXDdjIW9urklLk2eP8TSxU7ydP83AUE=";
+    };
+
+    nativeBuildInputs = [ installShellFiles ];
+    nativeInstallCheckInputs = [ versionCheckHook ];
+
+    hardeningDisable = optionals noLibc [
+      "pie"
+      "stackprotector"
+    ];
+
+    dontConfigure = true;
+    doCheck = stdenv.buildPlatform.canExecute hostPlatform;
+    doInstallCheck = true;
+    versionCheckProgram = "${placeholder "out"}/bin/${binary}";
+
+    # build without using Makefile as recommended by upstream
+    buildPhase = ''
+      runHook preBuild
+
+      $CC -o ${binary} ${escapeShellArgs cppflags} ${escapeShellArgs cflags} ${platform}_main.c ${escapeShellArgs libs}
+
+      runHook postBuild
+    '';
+
+    checkPhase = ''
+      runHook preCheck
+
+      $CC -o tests${exe} ${escapeShellArgs cppflags} test_main.c
+      ./tests${exe}
+
+      runHook postCheck
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      installBin ${binary}
+      installManPage u-config.1
+
+      # pkg-config-wrapper requires this to be provided by unwrapped package
+      mkdir -p "$out/share/aclocal"
+      ln -s ${finalAttrs.pkgM4} "$out/share/aclocal/pkg.m4"
+
+      runHook postInstall
+    '';
+
+    passthru.updateScript = nix-update-script { };
+
+    meta = {
+      description = "Smaller, simpler, portable pkg-config clone";
+      homepage = "https://github.com/skeeto/u-config";
+      license = with lib.licenses; [
+        unlicense # u-config
+        gpl2Plus # pkg.m4
+      ];
+
+      maintainers = with lib.maintainers; [
+        sigmanificient
+        marcin-serwin
+        mvs
+      ];
+
+      platforms = lib.platforms.all;
+      mainProgram = "pkg-config";
+    };
+  }
+)
diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
deleted file mode 100644
index 580e7e0b9adf..000000000000
--- a/pkgs/by-name/u-/u-config/package.nix
+++ /dev/null
@@ -1,166 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  noLibc ? stdenv.hostPlatform.isx86 && (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isMinGW),
-  installShellFiles,
-  versionCheckHook,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (
-  finalAttrs:
-  let
-    inherit (lib) optionals escapeShellArgs;
-    inherit (stdenv) hostPlatform;
-
-    exe = hostPlatform.extensions.executable;
-    binary = finalAttrs.meta.mainProgram + exe;
-
-    platform =
-      if noLibc then
-        (
-          with hostPlatform;
-          if isLinux && isx86_32 then
-            "linux_i686"
-          else if isLinux && isx86_64 then
-            "linux_amd64"
-          else if isMinGW then
-            "win32"
-          else
-            lib.warn "unsupported system ${system} for libc‐free version, falling back to generic" "generic"
-        )
-      else
-        "generic";
-
-    cppflags = lib.mapAttrsToList (name: value: "-D${name}=\"${value}\"") {
-      # set these to empty strings as there are no central directories for
-      # pkg-config modules, header files or libraries
-      PKG_CONFIG_PREFIX = "";
-      PKG_CONFIG_LIBDIR = "";
-      PKG_CONFIG_SYSTEM_INCLUDE_PATH = "";
-      PKG_CONFIG_SYSTEM_LIBRARY_PATH = "";
-    };
-
-    cflags = optionals noLibc (
-      [
-        # expose memset and memcpy in libmemory.c
-        "-DMEMSET"
-        "-DMEMCPY"
-
-        "-fno-builtin"
-        "-fno-asynchronous-unwind-tables"
-        "-Wl,--gc-sections"
-      ]
-      ++ (
-        if hostPlatform.isMinGW then
-          [
-            "-nostartfiles"
-          ]
-        else
-          [
-            "-nostdlib"
-            "-static"
-          ]
-      )
-    );
-
-    libs = optionals noLibc (
-      [ finalAttrs.libmemory ]
-      ++ optionals hostPlatform.isMinGW [
-        "-lkernel32"
-      ]
-    );
-  in
-  {
-    pname = "u-config";
-    version = "0.33.3";
-
-    outputs = [
-      "out"
-      "man"
-    ];
-
-    # fetch using fetchurl to permit use during bootstrap
-    src = fetchurl {
-      url = "https://github.com/skeeto/u-config/releases/download/v${finalAttrs.version}/u-config-${finalAttrs.version}.tar.gz";
-      hash = "sha256-wtSGgU99/UJ06Ww5+tmorhBx70It+cvfp2EO8fCH9ew=";
-    };
-
-    # provides memset and memcpy for libc‐free versions
-    libmemory = fetchurl {
-      url = "https://raw.githubusercontent.com/skeeto/w64devkit/cbb4c3f0df7e1412559fde793006b14b5d60b21c/src/libmemory.c";
-      hash = "sha256-7hkgWNsFpMk3x+cdOs7UgwOE8NvR8QM/q6izNHNYEjc=";
-    };
-
-    # u-config does not provide its own pkg.m4
-    pkgM4 = fetchurl {
-      url = "https://raw.githubusercontent.com/pkgconf/pkgconf/1d37e711cefe83e6b5393b424af4c94da4e7e9d3/pkg.m4";
-      hash = "sha256-B/kN59rXR4I0wXDdjIW9urklLk2eP8TSxU7ydP83AUE=";
-    };
-
-    nativeBuildInputs = [ installShellFiles ];
-    nativeInstallCheckInputs = [ versionCheckHook ];
-
-    hardeningDisable = optionals noLibc [
-      "pie"
-      "stackprotector"
-    ];
-
-    dontConfigure = true;
-    doCheck = stdenv.buildPlatform.canExecute hostPlatform;
-    doInstallCheck = true;
-    versionCheckProgram = "${placeholder "out"}/bin/${binary}";
-
-    # build without using Makefile as recommended by upstream
-    buildPhase = ''
-      runHook preBuild
-
-      $CC -o ${binary} ${escapeShellArgs cppflags} ${escapeShellArgs cflags} ${platform}_main.c ${escapeShellArgs libs}
-
-      runHook postBuild
-    '';
-
-    checkPhase = ''
-      runHook preCheck
-
-      $CC -o tests${exe} ${escapeShellArgs cppflags} test_main.c
-      ./tests${exe}
-
-      runHook postCheck
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      installBin ${binary}
-      installManPage u-config.1
-
-      # pkg-config-wrapper requires this to be provided by unwrapped package
-      mkdir -p "$out/share/aclocal"
-      ln -s ${finalAttrs.pkgM4} "$out/share/aclocal/pkg.m4"
-
-      runHook postInstall
-    '';
-
-    passthru.updateScript = nix-update-script { };
-
-    meta = {
-      description = "Smaller, simpler, portable pkg-config clone";
-      homepage = "https://github.com/skeeto/u-config";
-      license = with lib.licenses; [
-        unlicense # u-config
-        gpl2Plus # pkg.m4
-      ];
-
-      maintainers = with lib.maintainers; [
-        sigmanificient
-        marcin-serwin
-        mvs
-      ];
-
-      platforms = lib.platforms.all;
-      mainProgram = "pkg-config";
-    };
-  }
-)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78cb8d022fdb..de618e33c4e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7535,6 +7535,10 @@ with pkgs;
     })
   );
 
+  u-config = callPackage ../build-support/pkg-config-wrapper {
+    pkg-config = u-config-unwrapped;
+  };
+
   portableService = callPackage ../build-support/portable-service { };
 
   polar = callPackage ../tools/misc/polar { };
