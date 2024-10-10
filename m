From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darwin.adv_cmds: add locale data
Date: Thu, 10 Oct 2024 03:23:25 +0000
Message-ID: <347642.patch.92565df8dffa@nixpkgs.nixlore.dev>
In-Reply-To: <347642@nixpkgs.nixlore.dev>
References: <347642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347642/commits/92565df8dffae3307beae691e9e4fa5699be9fd2
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The locale data used on macOS has not been included in a source release
since adv_cmds-118. Unfortunately, that data cannot be parsed by the
commands in the current version of adv_cmds, and the data produced by
that version is not compatible with the current libc in macOS.

Since there is not a source of the actual data, this commit adds a
source using the locale data from FreeBSD. It’s close but not identical
to the data used on macOS.
---
 .../adv_cmds/package.nix                      | 100 ++++++++++++++++--
 1 file changed, 93 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix
index 9be410c0d47f..630edeefae36 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix
@@ -3,6 +3,9 @@
   apple-sdk,
   apple-sdk_11,
   bison,
+  bmake,
+  buildPackages,
+  fetchFromGitHub,
   flex,
   libxo,
   mkAppleDerivation,
@@ -29,6 +32,16 @@ let
         '${xnu}/bsd/sys/proc.h'
     '';
   };
+
+  # This data is not exactly what macOS has, but it’s close. The actual source does not appear to be part of the
+  # source releases anymore. There is some older data, but it is not compatible with the current version of adv_cmds.
+  localeSrc = fetchFromGitHub {
+    owner = "freebsd";
+    repo = "freebsd-src";
+    rev = "release/14.1.0";
+    hash = "sha256-k4Bs5zR17wHPYrL04aUyPswYGdCWVcRYZOTCDp2VTfk=";
+  };
+
 in
 mkAppleDerivation {
   releaseName = "adv_cmds";
@@ -63,10 +76,52 @@ mkAppleDerivation {
       substituteInPlace genwrap/$file \
         --replace-fail '/usr/local' "$out"
     done
+
+    # Set up the locale data
+    unpackFile '${localeSrc}'
+    LOCALE_TOPLEVEL=$PWD/source
+    chmod -R u+w "$LOCALE_TOPLEVEL/share"
+
+    # Remove these from `SUBDIRS` with sed because they’re always built otherwise
+    sed -i -e '/keys\|misc\|skel\|tabset\|termcap/d' "$LOCALE_TOPLEVEL/share/Makefile"
+
+    # Don’t set installed locale data ownership to root:wheel (let the builder take care of that).
+    substituteInPlace "$LOCALE_TOPLEVEL/share/mk/bsd.dirs.mk" \
+      --replace-fail '-g ''${''${dir}_GRP}' "" \
+      --replace-fail '-o ''${''${dir}_OWN}' ""
+
+    substituteInPlace "$LOCALE_TOPLEVEL/share/mk/bsd.files.mk" \
+      --replace-fail '-g ''${''${group}GRP_''${file}}' "" \
+      --replace-fail '-o ''${''${group}OWN_''${file}}' ""
+  '';
+
+  dontUpdateAutotoolsGnuConfigScripts = true;
+
+  preConfigure = ''
+    makeFlags+=(-m "$LOCALE_TOPLEVEL/share/mk")
   '';
 
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
 
+  makeFlags = [
+    "-DWITH_LOCALES"
+    "-DWITHOUT_BSNMP"
+    "-DWITHOUT_CDDL"
+    "-DWITHOUT_DICT"
+    "-DWITHOUT_EXAMPLES"
+    "-DWITHOUT_ICONV"
+    "-DWITHOUT_MAKE"
+    "-DWITHOUT_MAN"
+    "-DWITHOUT_SENDMAIL"
+    "-DWITHOUT_SHAREDOCS"
+    "-DWITHOUT_SYSCONS"
+    "-DWITHOUT_TESTS"
+    "-DWITHOUT_VT"
+    "-DWITHOUT_ZONEINFO"
+    "-C"
+    "share"
+  ];
+
   buildInputs = [
     # Use the 11.3 SDK because CMake depends on adv_cmds.ps, so it can’t simply be omitted when using an older SDK.
     apple-sdk_11
@@ -76,26 +131,57 @@ mkAppleDerivation {
 
   nativeBuildInputs = [
     bison
+    bmake
     flex
     pkg-config
   ];
 
+  enableParallelBuilding = true;
+
   mesonFlags = [
     # Even though adv_cmds is built with a newer SDK, the default SDK is still the deployment target.
     # Don’t built packages that use newer APIs unnecessarily.
     (lib.mesonOption "sdk_version" (lib.getVersion apple-sdk))
   ];
 
-  postBuild = ''
-    # Build the locales TODO
-  '';
-  # timedef - grep -v -E '^(#$$|#[ ])' < ${.IMPSRC} > ${.TARGET}
+  buildPhase =
+    ''
+      ninjaBuildPhase
+    ''
+    +
+      # Cross-compilation requires using adv_cmds from the buildPlatform.
+      (
+        if stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform then
+          ''
+            export PATH=$PWD:$PATH
+          ''
+        else
+          ''
+            export PATH=$PWD:${lib.getBin buildPackages.darwin.adv_cmds}/bin
+          ''
+      )
+    + ''
+      pushd "$LOCALE_TOPLEVEL"
+      bmakeBuildPhase
+      popd
+    '';
+
+  enableParallelInstalling = true;
+
+  installFlags = [
+    "SHAREDIR=${placeholder "locale"}/share"
+    "INSTALL_SYMLINK=ln -s"
+    "SYMLINK="
+  ];
+
+  installPhase = ''
+    ninjaInstallPhase
 
-  postInstall = ''
-    moveToOutput share/locale "$locale"
     moveToOutput bin/ps "$ps"
     ln -s "$ps/bin/ps" "$out/bin/ps"
-    mkdir -p "$locale/share/locale"
+
+    cd "$LOCALE_TOPLEVEL"
+    bmakeInstallPhase
   '';
 
   meta = {
