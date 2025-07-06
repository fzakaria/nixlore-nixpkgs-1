From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lvm2: build binaries also when linking statically
Date: Sun, 06 Jul 2025 09:16:53 +0000
Message-ID: <422888.patch.933f52d9eac0@nixpkgs.nixlore.dev>
In-Reply-To: <422888@nixpkgs.nixlore.dev>
References: <422888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422888/commits/933f52d9eac0d2555345fe2f693b953e0101541a
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The util-linux infinite recursion does not happen any more.
---
 pkgs/os-specific/linux/lvm2/common.nix | 53 ++++++++++----------------
 1 file changed, 20 insertions(+), 33 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
index e5c480935230..1f94a9a9afd8 100644
--- a/pkgs/os-specific/linux/lvm2/common.nix
+++ b/pkgs/os-specific/linux/lvm2/common.nix
@@ -16,9 +16,6 @@
   udevSupport ? !stdenv.hostPlatform.isStatic,
   udev,
   udevCheckHook,
-  onlyLib ? stdenv.hostPlatform.isStatic,
-  # Otherwise we have a infinity recursion during static compilation
-  enableUtilLinux ? !stdenv.hostPlatform.isStatic,
   util-linux,
   enableVDO ? false,
   vdo,
@@ -61,7 +58,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals udevSupport [
     udev
   ]
-  ++ lib.optionals (!onlyLib) [
+  ++ [
     libuuid
   ]
   ++ lib.optionals enableVDO [
@@ -77,7 +74,7 @@ stdenv.mkDerivation rec {
     "--with-systemd-run=/run/current-system/systemd/bin/systemd-run"
     "--with-default-profile-subdir=profile.d"
   ]
-  ++ lib.optionals (!onlyLib) (
+  ++ (
     if enableCmdlib then
       [
         "--bindir=${placeholder "out"}/bin"
@@ -136,7 +133,7 @@ stdenv.mkDerivation rec {
       in
       {
         inherit coreutils;
-        util_linux = optionalTool enableUtilLinux util-linux;
+        util_linux = util-linux;
         mdadm = optionalTool enableMdadm mdadm;
         multipath_tools = optionalTool enableMultipath multipath-tools;
         vdo = optionalTool enableVDO vdo;
@@ -151,13 +148,9 @@ stdenv.mkDerivation rec {
   doCheck = false; # requires root
   doInstallCheck = true;
 
-  makeFlags =
-    lib.optionals udevSupport [
-      "SYSTEMD_GENERATOR_DIR=${placeholder "out"}/lib/systemd/system-generators"
-    ]
-    ++ lib.optionals onlyLib [
-      "libdm.device-mapper"
-    ];
+  makeFlags = lib.optionals udevSupport [
+    "SYSTEMD_GENERATOR_DIR=${placeholder "out"}/lib/systemd/system-generators"
+  ];
 
   enableParallelBuilding = true;
 
@@ -178,38 +171,32 @@ stdenv.mkDerivation rec {
     "install_tmpfiles_configuration"
   ];
 
-  installPhase = lib.optionalString onlyLib ''
-    make -C libdm install_${if stdenv.hostPlatform.isStatic then "static" else "dynamic"}
-    make -C libdm install_include
-    make -C libdm install_pkgconfig
-  '';
+  # TODO remove in staging
+  installPhase = "";
 
   # only split bin and lib out from out if cmdlib isn't enabled
   outputs = [
     "out"
-  ]
-  ++ lib.optionals (!onlyLib) [
     "dev"
     "man"
     "scripts"
   ]
-  ++ lib.optionals (!onlyLib && !enableCmdlib) [
+  ++ lib.optionals (!enableCmdlib) [
     "bin"
     "lib"
   ];
 
-  postInstall =
-    lib.optionalString (!onlyLib) ''
-      moveToOutput bin/fsadm $scripts
-      moveToOutput bin/blkdeactivate $scripts
-      moveToOutput bin/lvmdump $scripts
-      moveToOutput bin/lvm_import_vdo $scripts
-      moveToOutput bin/lvmpersist $scripts
-      moveToOutput libexec/lvresize_fs_helper $scripts/lib
-    ''
-    + lib.optionalString (!enableCmdlib) ''
-      moveToOutput lib/libdevmapper.so $lib
-    '';
+  postInstall = ''
+    moveToOutput bin/fsadm $scripts
+    moveToOutput bin/blkdeactivate $scripts
+    moveToOutput bin/lvmdump $scripts
+    moveToOutput bin/lvm_import_vdo $scripts
+    moveToOutput bin/lvmpersist $scripts
+    moveToOutput libexec/lvresize_fs_helper $scripts/lib
+  ''
+  + lib.optionalString (!enableCmdlib) ''
+    moveToOutput lib/libdevmapper${stdenv.hostPlatform.extensions.library} $lib
+  '';
 
   outputChecks = lib.optionalAttrs (!stdenv.hostPlatform.isStatic && !enableVDO) {
     out.disallowedRequisites = [
