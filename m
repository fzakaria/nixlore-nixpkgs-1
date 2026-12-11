From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: run tests by default
Date: Fri, 11 Dec 2026 11:32:03 +0000
Message-ID: <600742.patch.4a7172db7000@nixpkgs.nixlore.dev>
In-Reply-To: <600742@nixpkgs.nixlore.dev>
References: <600742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600742/commits/4a7172db7000d05b5517ef197d7c483144b5af0a
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/default.nix | 243 +++++++++----------
 1 file changed, 121 insertions(+), 122 deletions(-)

diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index c5152ae49eee..82086a909255 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -10,9 +10,12 @@
   enableCETRuntimeDefault ? false,
   pkgsBuildBuild,
   libgcc,
-  coreutils,
+  buildPackages,
   replaceVars,
   libidn2,
+
+  # Run tests by default in native builds
+  doCheck ? stdenv.hostPlatform == stdenv.buildPlatform,
 }:
 
 let
@@ -216,129 +219,125 @@ in
         (previousAttrs.passthru or { })
         // lib.optionalAttrs (libgcc != null) {
           inherit libgcc;
-        }
-        // {
-          tests.withCheck = finalAttrs.finalPackage.overrideAttrs (attrs: {
-            doInstallCheck = true;
-
-            env = attrs.env // {
-              NIX_CFLAGS_COMPILE =
-                (attrs.env.NIX_CFLAGS_COMPILE or "") + lib.optionalString stdenv.cc.isGNU " -Wno-attributes";
-
-              BASH_SHELL = "";
-            };
-
-            patches = (attrs.patches or [ ]) ++ [
-              # Match common.nix patch to libidn2
-              (replaceVars ./fix-libidn2-path-tests.patch { libidn2 = lib.getLib libidn2; })
-              # elf/Makefile is missing the LD_LIBRARY_PATH environment needed for tst-ptrguard-static-dlopen
-              ./fix-tst-ptrguard-static-dlopen.patch
-            ];
-
-            installCheckInputs = (attrs.installCheckInputs or [ ]) ++ lib.optionals (libgcc != null) [ libgcc ];
-
-            installCheckFlags = [
-              # Tests fail to build with:
-              # msgfmt: Cannot convert from "ISO-8859-1" to "UTF-8". msgfmt relies on iconv(), and iconv() does not support this conversion.
-              # This allows tests to build but tests relying on message catalogs need to be disabled
-              "MSGFMT=:"
-
-              # Disable tests incompatible with the build sandbox
-              (
-                "tests-unsupported += "
-                + builtins.concatStringsSep " " [
-                  # Fail to build with
-                  # copy relocation against non-copyable protected symbol  ...
-                  "tst-protected1a"
-                  "tst-protected1b"
-                  "vismain"
-
-                  # Issue with message catalogs
-                  "tst-strerror"
-                  "tst-strsignal"
-
-                  # Mismatch between sandbox /dev mount-layout and test assumptions
-                  "tst-support_descriptors"
-
-                  # Requires suid
-                  "tst-setuid3"
-                  "tst-chmod"
-                  "tst-spawn4"
-                  "tst-spawn4-compat"
-                  "tst-spawn4-pidfd"
-
-                  # Test is too resource heavy and might timeout
-                  "tst-malloc-too-large-malloc-hugetlb2"
-
-                  # Flaky tests (can't reproduce failure in a consistent manner to debug)
-                  "tst-sched_setattr"
-                  "tst-sched_setattr-thread"
-                  "tst-sched1"
-
-                  # Depend on /etc/ld.so.cache which is removed from the packaging
-                  "tst-tunconf1"
-                  "tst-rtld-dash-dash"
-                  "tst-rtld-does-not-exist"
-                ]
-              )
-
-              # Skip all tests-container
-              # Rely on building and testing a chroot environment with /etc/ld.so.cache, which is removed from this packaging
-              "tests-container="
-            ];
-
-            preInstallCheck = ''
-                patchShebangs ../scripts ../iconv
-
-                  # Un-hiding __nss_files_fopen in common.nix makes its internal callers reach it through
-                  # the PLT, which the elf/check-localplt test flags as an "Extra PLT
-                  # reference". Whitelist it as optional in expected PLT data so the test
-                  # still passes.
-                  find ../sysdeps -name localplt.data -exec \
-                    sed -i -e '$a\libc.so: __nss_files_fopen ?' {} +
-
-                  # cat (coreutils)
-                  substituteInPlace \
-                    ../stdio-common/test-popen.c \
-                    ../stdio-common/tstscanf.c \
-                    ../stdio-common/xbug.c \
-                    --replace-fail "/bin/cat" "${lib.getExe' coreutils "cat"}"
-
-                  # pwd (coreutils)
-                  substituteInPlace \
-                    ../posix/tst-spawn-chdir.c \
-                    --replace-fail "/bin/pwd" "${lib.getExe' coreutils "pwd"}"
-
-                  # Check Nix store instead of non-existing /usr directory (just basic directory permission checks)
-                  substituteInPlace \
-                    ../posix/tst-execveat.c \
-                    --replace-fail '"/usr"' "\"$NIX_STORE\""
-
-                  # check-abi-libc diffs the static reference abilist (sysdeps/**/libc.abilist)
-                  # against this build's real symbols. _nl_default_dirname is set to LOCALEDIR.
-                  # Upstream's abilist assumes a short FHS path (e.g. "/usr/lib64/locale", sizeof 0x12),
-                  # but Nix store paths are much longer, so the compiled array's size differs here.
-                  # Patch every arch's abilist to the real size for this build , i.e. `$out/share/locale`
-                  localedirSuffix="/share/locale"
-                  localedirSize=$(( ''${#out} + ''${#localedirSuffix} + 1 ))
-                  localedirHex=$(printf '0x%x' "$localedirSize")
-                  find ../sysdeps -name 'libc.abilist' -exec \
-                    sed -i -E "s/(_nl_default_dirname D )0x[0-9a-fA-F]+/\1$localedirHex/" {} +
-
-              # Hack to disable "format" hardening only for building tests
-              local oldHardeningFlags="$NIX_HARDENING_ENABLE"
-              export NIX_HARDENING_ENABLE="$(echo "$NIX_HARDENING_ENABLE" | sed -e 's/\bformat\b//')"
-            '';
-
-            postInstallCheck = ''
-              # Restore the original hardening flags after the install check
-              export NIX_HARDENING_ENABLE="$oldHardeningFlags"
-            '';
-
-            installCheckTarget = "check";
-          });
         };
 
+      doInstallCheck = doCheck;
+
+      patches =
+        (previousAttrs.patches or [ ])
+        ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [
+          # Match common.nix patch to libidn2
+          (replaceVars ./fix-libidn2-path-tests.patch { libidn2 = lib.getLib libidn2; })
+        ]
+        ++ [
+          # elf/Makefile is missing the LD_LIBRARY_PATH environment needed for tst-ptrguard-static-dlopen
+          ./fix-tst-ptrguard-static-dlopen.patch
+        ];
+
+      installCheckInputs = lib.optionals (libgcc != null) [ libgcc ];
+
+      installCheckFlags = [
+        # Tests fail to build with:
+        # msgfmt: Cannot convert from "ISO-8859-1" to "UTF-8". msgfmt relies on iconv(), and iconv() does not support this conversion.
+        # This allows tests to build but tests relying on message catalogs need to be disabled
+        "MSGFMT=:"
+
+        # config.make sets BASH=/bin/sh, which can't run bash test scripts
+        "BASH=${stdenv.shell}"
+
+        # Disable tests incompatible with the build sandbox
+        (
+          "tests-unsupported += "
+          + builtins.concatStringsSep " " [
+            # Fail to build with
+            # copy relocation against non-copyable protected symbol  ...
+            "tst-protected1a"
+            "tst-protected1b"
+            "vismain"
+
+            # Issue with message catalogs
+            "tst-strerror"
+            "tst-strsignal"
+
+            # Mismatch between sandbox /dev mount-layout and test assumptions
+            "tst-support_descriptors"
+
+            # Requires suid
+            "tst-setuid3"
+            "tst-chmod"
+            "tst-spawn4"
+            "tst-spawn4-compat"
+            "tst-spawn4-pidfd"
+
+            # Test is too resource heavy and might timeout
+            "tst-malloc-too-large-malloc-hugetlb2"
+
+            # Flaky tests (can't reproduce failure in a consistent manner to debug)
+            "tst-sched_setattr"
+            "tst-sched_setattr-thread"
+            "tst-sched1"
+
+            # Depend on /etc/ld.so.cache which is removed from the packaging
+            "tst-tunconf1"
+            "tst-rtld-dash-dash"
+            "tst-rtld-does-not-exist"
+          ]
+        )
+
+        # Skip all tests-container
+        # Rely on building and testing a chroot environment with /etc/ld.so.cache, which is removed from this packaging
+        "tests-container="
+      ];
+
+      preInstallCheck = ''
+        patchShebangs ../scripts ../iconv
+
+        # Un-hiding __nss_files_fopen in common.nix makes its internal callers reach it through
+        # the PLT, which the elf/check-localplt test flags as an "Extra PLT
+        # reference". Whitelist it as optional in expected PLT data so the test
+        # still passes.
+        find ../sysdeps -name localplt.data -exec \
+          sed -i -e '$a\libc.so: __nss_files_fopen ?' {} +
+
+        # Use the buildPackages.coreutils to avoid recursion when cross-compiling
+        substituteInPlace \
+          ../stdio-common/test-popen.c \
+          ../stdio-common/tstscanf.c \
+          ../stdio-common/xbug.c \
+          --replace-fail "/bin/cat" "${lib.getExe' buildPackages.coreutils "cat"}"
+
+        substituteInPlace \
+          ../posix/tst-spawn-chdir.c \
+          --replace-fail "/bin/pwd" "${lib.getExe' buildPackages.coreutils "pwd"}"
+
+        # Check Nix store instead of non-existing /usr directory (just basic directory permission checks)
+        substituteInPlace \
+          ../posix/tst-execveat.c \
+          --replace-fail '"/usr"' "\"$NIX_STORE\""
+
+        # check-abi-libc diffs the static reference abilist (sysdeps/**/libc.abilist)
+        # against this build's real symbols. _nl_default_dirname is set to LOCALEDIR.
+        # Upstream's abilist assumes a short FHS path (e.g. "/usr/lib64/locale", sizeof 0x12),
+        # but Nix store paths are much longer, so the compiled array's size differs here.
+        # Patch every arch's abilist to the real size for this build , i.e. `$out/share/locale`
+        localedirSuffix="/share/locale"
+        localedirSize=$(( ''${#out} + ''${#localedirSuffix} + 1 ))
+        localedirHex=$(printf '0x%x' "$localedirSize")
+        find ../sysdeps -name 'libc.abilist' -exec \
+          sed -i -E "s/(_nl_default_dirname D )0x[0-9a-fA-F]+/\1$localedirHex/" {} +
+
+        # Hack to disable "format" hardening only for building tests
+        local oldHardeningFlags="$NIX_HARDENING_ENABLE"
+        export NIX_HARDENING_ENABLE="$(echo "$NIX_HARDENING_ENABLE" | sed -e 's/\bformat\b//')"
+      '';
+
+      postInstallCheck = ''
+        # Restore the original hardening flags after the install check
+        export NIX_HARDENING_ENABLE="$oldHardeningFlags"
+      '';
+
+      installCheckTarget = "check-parallel";
+
       meta = (previousAttrs.meta or { }) // {
         description = "GNU C Library";
         identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnu" previousAttrs.passthru.minorRelease;
