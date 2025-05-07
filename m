From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linuxManualConfig: add vmlinux to dev output
Date: Wed, 07 May 2025 07:42:09 +0000
Message-ID: <404864.patch.15243e2bfa2a@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864/commits/15243e2bfa2a75745107828ee959aad6987456a9
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the `vmlinux` ELF file to the `dev` output of the
`linuxManualConfig` derivation unconditionally, making it easier to
access the kernel ELF file without creating a modular kernel, which
previously has been the requirement for the `dev` output.

This previous decision was made because `$dev/vmlinux` was added in
53a4582 and broke non-`isModular` builds because the `dev` output is
conditional on `isModular`. 7ce1f0b wanted to fix this, and did so by
(unnecessarily) making `$dev/vmlinux` also conditional, even though
making the entire `dev` output uncoditional would also work.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 1771d9880b29..1efc0518c1e8 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -183,14 +183,15 @@ lib.makeOverridable (
         ];
 
       in
-      (optionalAttrs isModular {
+      {
         outputs = [
           "out"
           "dev"
+        ]
+        ++ optionals isModular [
           "modules"
         ];
-      })
-      // {
+
         __structuredAttrs = true;
 
         passthru = rec {
@@ -445,10 +446,11 @@ lib.makeOverridable (
         # which trips the broken symlink check. So, just skip it. We'll know if it explodes.
         dontCheckForBrokenSymlinks = true;
 
-        postInstall = optionalString isModular ''
+        postInstall = ''
           mkdir -p $dev
           cp vmlinux $dev/
-
+        ''
+        + optionalString isModular ''
           mkdir -p $dev/lib/modules/${modDirVersion}/build/scripts
           cp -rL ../scripts/gdb/ $dev/lib/modules/${modDirVersion}/build/scripts
 
@@ -478,10 +480,10 @@ lib.makeOverridable (
           for f in arch/powerpc/lib/crtsavres.o arch/arm64/kernel/ftrace-mod.o; do
             if [ -f "$buildRoot/$f" ]; then
               cp $buildRoot/$f $dev/lib/modules/${modDirVersion}/build/$f
-            fi
+             fi
           done
 
-          # !!! No documentation on how much of the source tree must be kept
+            # !!! No documentation on how much of the source tree must be kept
           # If/when kernel builds fail due to missing files, you can add
           # them here. Note that we may see packages requiring headers
           # from drivers/ in the future; it adds 50M to keep all of its
