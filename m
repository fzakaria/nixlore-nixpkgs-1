From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu74: init at 74.2
Date: Wed, 24 Jan 2024 01:08:34 +0000
Message-ID: <283359.patch.70f7ae4b7196@nixpkgs.nixlore.dev>
In-Reply-To: <283359@nixpkgs.nixlore.dev>
References: <283359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283359/commits/70f7ae4b7196eab09f4c7126e5299a7fc34aaf8a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icu74/base.nix    | 108 ++++++++++++++++++++++++++++++
 pkgs/by-name/ic/icu74/package.nix |  17 +++++
 pkgs/top-level/all-packages.nix   |   3 +
 3 files changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/ic/icu74/base.nix
 create mode 100644 pkgs/by-name/ic/icu74/package.nix

diff --git a/pkgs/by-name/ic/icu74/base.nix b/pkgs/by-name/ic/icu74/base.nix
new file mode 100644
index 000000000000..c5e46fa4530d
--- /dev/null
+++ b/pkgs/by-name/ic/icu74/base.nix
@@ -0,0 +1,108 @@
+{ version, sha256, patches ? [], patchFlags ? [] }:
+{ stdenv, lib, fetchurl, fixDarwinDylibNames
+  # Cross-compiled icu4c requires a build-root of a native compile
+, buildRootOnly ? false, nativeBuildRoot
+, testers
+}:
+
+let
+  pname = "icu4c";
+
+  baseAttrs = {
+    src = fetchurl {
+      url = "https://github.com/unicode-org/icu/releases/download/release-${lib.replaceStrings [ "." ] [ "-" ] version}/icu4c-${lib.replaceStrings [ "." ] [ "_" ] version}-src.tgz";
+      inherit sha256;
+    };
+
+    postUnpack = ''
+      sourceRoot=''${sourceRoot}/source
+      echo Source root reset to ''${sourceRoot}
+    '';
+
+    # https://sourceware.org/glibc/wiki/Release/2.26#Removal_of_.27xlocale.h.27
+    postPatch = if (stdenv.hostPlatform.libc == "glibc" || stdenv.hostPlatform.libc == "musl") && lib.versionOlder version "62.1"
+      then "substituteInPlace i18n/digitlst.cpp --replace '<xlocale.h>' '<locale.h>'"
+      else null; # won't find locale_t on darwin
+
+    inherit patchFlags patches;
+
+    preConfigure = ''
+      sed -i -e "s|/bin/sh|${stdenv.shell}|" configure
+
+      # $(includedir) is different from $(prefix)/include due to multiple outputs
+      sed -i -e 's|^\(CPPFLAGS = .*\) -I\$(prefix)/include|\1 -I$(includedir)|' config/Makefile.inc.in
+    '' + lib.optionalString stdenv.isAarch32 ''
+      # From https://archlinuxarm.org/packages/armv7h/icu/files/icudata-stdlibs.patch
+      sed -e 's/LDFLAGSICUDT=-nodefaultlibs -nostdlib/LDFLAGSICUDT=/' -i config/mh-linux
+    '';
+
+    configureFlags = [ "--disable-debug" ]
+      ++ lib.optional (stdenv.isFreeBSD || stdenv.isDarwin) "--enable-rpath"
+      ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "--with-cross-build=${nativeBuildRoot}";
+
+    enableParallelBuilding = true;
+
+    meta = with lib; {
+      description = "Unicode and globalization support library";
+      homepage = "https://icu.unicode.org/";
+      maintainers = with maintainers; [ raskin ];
+      pkgConfigModules = [
+        "icu-i18n"
+        "icu-io"
+        "icu-uc"
+      ];
+      platforms = platforms.all;
+    };
+  };
+
+  realAttrs = baseAttrs // {
+    name = pname + "-" + version;
+
+    outputs = [ "out" "dev" ];
+    outputBin = "dev";
+
+    # FIXME: This fixes dylib references in the dylibs themselves, but
+    # not in the programs in $out/bin.
+    nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+
+    # remove dependency on bootstrap-tools in early stdenv build
+    postInstall = lib.optionalString stdenv.isDarwin ''
+      sed -i 's/INSTALL_CMD=.*install/INSTALL_CMD=install/' $out/lib/icu/${version}/pkgdata.inc
+    '' + (let
+      replacements = [
+        { from = "\${prefix}/include"; to = "${placeholder "dev"}/include"; } # --cppflags-searchpath
+        { from = "\${pkglibdir}/Makefile.inc"; to = "${placeholder "dev"}/lib/icu/Makefile.inc"; } # --incfile
+        { from = "\${pkglibdir}/pkgdata.inc"; to = "${placeholder "dev"}/lib/icu/pkgdata.inc"; } # --incpkgdatafile
+      ];
+    in ''
+      substituteInPlace "$dev/bin/icu-config" \
+        ${lib.concatMapStringsSep " " (r: "--replace '${r.from}' '${r.to}'") replacements}
+    '');
+
+    postFixup = ''moveToOutput lib/icu "$dev" '';
+  };
+
+  buildRootOnlyAttrs = baseAttrs // {
+    name = pname + "-build-root-" + version;
+
+    preConfigure = baseAttrs.preConfigure + ''
+      mkdir build
+      cd build
+      configureScript=../configure
+    '';
+
+    postBuild = ''
+      cd ..
+      mv build $out
+      echo "Doing build-root only, exiting now" >&2
+      exit 0
+    '';
+  };
+
+  attrs = if buildRootOnly
+            then buildRootOnlyAttrs
+          else realAttrs;
+in
+stdenv.mkDerivation (finalAttrs: attrs // {
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+})
diff --git a/pkgs/by-name/ic/icu74/package.nix b/pkgs/by-name/ic/icu74/package.nix
new file mode 100644
index 000000000000..bc2ed685e32a
--- /dev/null
+++ b/pkgs/by-name/ic/icu74/package.nix
@@ -0,0 +1,17 @@
+
+{ stdenv, lib, fetchurl, fixDarwinDylibNames, nativeBuildRoot, testers, buildRootOnly ? false }:
+
+let
+  version = "74.2";
+  license = fetchurl {
+    url = "https://github.com/unicode-org/icu/raw/release-${lib.replaceStrings [ "." ] [ "-" ] version}/LICENSE";
+    hash = "sha256-F1EM96WLSHm4h+wFpF1yzxtzVE3Z7H5y8gEQ7RBCKe4=";
+  };
+in
+(import ./base.nix {
+  inherit version;
+  sha256 = "sha256-Xk+xHWo+a4WvtV3o2opxU48dj9ZPzok5hrN9YOW7AJE=";
+} { inherit stdenv lib fetchurl fixDarwinDylibNames nativeBuildRoot testers buildRootOnly; }).overrideAttrs {
+  # https://unicode-org.atlassian.net/browse/ICU-22601
+  postPatch = "cp --remove-destination ${license} ../LICENSE";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79239e00c3e1..b6bded7582cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22098,6 +22098,9 @@ with pkgs;
   icu73 = callPackage ../development/libraries/icu/73.nix ({
     nativeBuildRoot = buildPackages.icu72.override { buildRootOnly = true; };
   });
+  icu74 = callPackage ../by-name/ic/icu74/package.nix ({
+    nativeBuildRoot = buildPackages.icu74.override { buildRootOnly = true; };
+  });
 
   icu = icu73;
 
