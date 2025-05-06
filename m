From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linuxManualConfig: add vmlinux output
Date: Tue, 06 May 2025 18:56:21 +0000
Message-ID: <404715.patch.46139088f55a@nixpkgs.nixlore.dev>
In-Reply-To: <404715@nixpkgs.nixlore.dev>
References: <404715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404715/commits/46139088f55a83feceeead28f6c60d158b1b6d2c
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a `vmlinux` output to the `linuxManualConfig` derivation, making it easier to access the kernel ELF file without creating a modular kernel, which previously has been the requirement for the `dev` output, in which the `vmlinux` file lived.
---
 .../linux/kernel/manual-config.nix            | 124 +++++++++---------
 1 file changed, 64 insertions(+), 60 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index e99473a4e723..dac0677ce041 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -176,13 +176,12 @@ lib.makeOverridable (
           ];
 
       in
-      (optionalAttrs isModular {
+      {
         outputs = [
           "out"
-          "dev"
-        ];
-      })
-      // {
+          "vmlinux"
+        ] ++ lib.optionals isModular [ "dev" ];
+
         passthru = rec {
           inherit
             version
@@ -427,77 +426,82 @@ lib.makeOverridable (
         # which trips the broken symlink check. So, just skip it. We'll know if it explodes.
         dontCheckForBrokenSymlinks = true;
 
-        postInstall = optionalString isModular ''
-          mkdir -p $dev
-          cp vmlinux $dev/
-          if [ -z "''${dontStrip-}" ]; then
-            installFlagsArray+=("INSTALL_MOD_STRIP=1")
-          fi
-          make modules_install $makeFlags "''${makeFlagsArray[@]}" \
-            $installFlags "''${installFlagsArray[@]}"
-          unlink $out/lib/modules/${modDirVersion}/build
-          rm -f $out/lib/modules/${modDirVersion}/source
+        postInstall =
+          ''
+            mkdir -p $vmlinux
+            cp vmlinux $vmlinux/vmlinux
+          ''
+          + optionalString isModular ''
+            ln -s $dev/vmlinux $vmlinux/vmlinux
 
-          mkdir -p $dev/lib/modules/${modDirVersion}/{build,source}
+            if [ -z "''${dontStrip-}" ]; then
+              installFlagsArray+=("INSTALL_MOD_STRIP=1")
+            fi
+            make modules_install $makeFlags "''${makeFlagsArray[@]}" \
+              $installFlags "''${installFlagsArray[@]}"
+            unlink $out/lib/modules/${modDirVersion}/build
+            rm -f $out/lib/modules/${modDirVersion}/source
 
-          # To save space, exclude a bunch of unneeded stuff when copying.
-          (cd .. && rsync --archive --prune-empty-dirs \
-              --exclude='/build/' \
-              * $dev/lib/modules/${modDirVersion}/source/)
+            mkdir -p $dev/lib/modules/${modDirVersion}/{build,source}
 
-          cd $dev/lib/modules/${modDirVersion}/source
+            # To save space, exclude a bunch of unneeded stuff when copying.
+            (cd .. && rsync --archive --prune-empty-dirs \
+                --exclude='/build/' \
+                * $dev/lib/modules/${modDirVersion}/source/)
 
-          cp $buildRoot/{.config,Module.symvers} $dev/lib/modules/${modDirVersion}/build
-          make modules_prepare $makeFlags "''${makeFlagsArray[@]}" O=$dev/lib/modules/${modDirVersion}/build
+            cd $dev/lib/modules/${modDirVersion}/source
 
-          # For reproducibility, removes accidental leftovers from a `cc1` call
-          # from a `try-run` call from the Makefile
-          rm -f $dev/lib/modules/${modDirVersion}/build/.[0-9]*.d
+            cp $buildRoot/{.config,Module.symvers} $dev/lib/modules/${modDirVersion}/build
+            make modules_prepare $makeFlags "''${makeFlagsArray[@]}" O=$dev/lib/modules/${modDirVersion}/build
 
-          # Keep some extra files on some arches (powerpc, aarch64)
-          for f in arch/powerpc/lib/crtsavres.o arch/arm64/kernel/ftrace-mod.o; do
-            if [ -f "$buildRoot/$f" ]; then
-              cp $buildRoot/$f $dev/lib/modules/${modDirVersion}/build/$f
-            fi
-          done
+            # For reproducibility, removes accidental leftovers from a `cc1` call
+            # from a `try-run` call from the Makefile
+            rm -f $dev/lib/modules/${modDirVersion}/build/.[0-9]*.d
 
-          # !!! No documentation on how much of the source tree must be kept
-          # If/when kernel builds fail due to missing files, you can add
-          # them here. Note that we may see packages requiring headers
-          # from drivers/ in the future; it adds 50M to keep all of its
-          # headers on 3.10 though.
+            # Keep some extra files on some arches (powerpc, aarch64)
+            for f in arch/powerpc/lib/crtsavres.o arch/arm64/kernel/ftrace-mod.o; do
+              if [ -f "$buildRoot/$f" ]; then
+                cp $buildRoot/$f $dev/lib/modules/${modDirVersion}/build/$f
+              fi
+            done
 
-          chmod u+w -R ..
-          arch=$(cd $dev/lib/modules/${modDirVersion}/build/arch; ls)
+            # !!! No documentation on how much of the source tree must be kept
+            # If/when kernel builds fail due to missing files, you can add
+            # them here. Note that we may see packages requiring headers
+            # from drivers/ in the future; it adds 50M to keep all of its
+            # headers on 3.10 though.
 
-          # Remove unused arches
-          for d in $(cd arch/; ls); do
-            if [ "$d" = "$arch" ]; then continue; fi
-            if [ "$arch" = arm64 ] && [ "$d" = arm ]; then continue; fi
-            rm -rf arch/$d
-          done
+            chmod u+w -R ..
+            arch=$(cd $dev/lib/modules/${modDirVersion}/build/arch; ls)
 
-          # Remove all driver-specific code (50M of which is headers)
-          rm -fR drivers
+            # Remove unused arches
+            for d in $(cd arch/; ls); do
+              if [ "$d" = "$arch" ]; then continue; fi
+              if [ "$arch" = arm64 ] && [ "$d" = arm ]; then continue; fi
+              rm -rf arch/$d
+            done
 
-          # Keep all headers
-          find .  -type f -name '*.h' -print0 | xargs -0 -r chmod u-w
+            # Remove all driver-specific code (50M of which is headers)
+            rm -fR drivers
 
-          # Keep linker scripts (they are required for out-of-tree modules on aarch64)
-          find .  -type f -name '*.lds' -print0 | xargs -0 -r chmod u-w
+            # Keep all headers
+            find .  -type f -name '*.h' -print0 | xargs -0 -r chmod u-w
 
-          # Keep root and arch-specific Makefiles
-          chmod u-w Makefile arch/"$arch"/Makefile*
+            # Keep linker scripts (they are required for out-of-tree modules on aarch64)
+            find .  -type f -name '*.lds' -print0 | xargs -0 -r chmod u-w
 
-          # Keep whole scripts dir
-          chmod u-w -R scripts
+            # Keep root and arch-specific Makefiles
+            chmod u-w Makefile arch/"$arch"/Makefile*
 
-          # Delete everything not kept
-          find . -type f -perm -u=w -print0 | xargs -0 -r rm
+            # Keep whole scripts dir
+            chmod u-w -R scripts
 
-          # Delete empty directories
-          find -empty -type d -delete
-        '';
+            # Delete everything not kept
+            find . -type f -perm -u=w -print0 | xargs -0 -r rm
+
+            # Delete empty directories
+            find -empty -type d -delete
+          '';
 
         requiredSystemFeatures = [ "big-parallel" ];
 
