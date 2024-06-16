From: "Anders Hennum" <git@andehen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] snowsql: Add support for darwin platforms
Date: Sun, 16 Jun 2024 17:29:56 +0000
Message-ID: <320328.patch.6e634f869d8c@nixpkgs.nixlore.dev>
In-Reply-To: <320328@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328/commits/6e634f869d8cf5b20e0d82ed5376b1265adc102c
X-GitHub-Login: andehen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/snowsql/darwin.nix  | 56 ++++++++++++++++++++++
 pkgs/applications/misc/snowsql/default.nix | 53 +++++---------------
 pkgs/applications/misc/snowsql/linux.nix   | 45 +++++++++++++++++
 3 files changed, 113 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/applications/misc/snowsql/darwin.nix
 create mode 100644 pkgs/applications/misc/snowsql/linux.nix

diff --git a/pkgs/applications/misc/snowsql/darwin.nix b/pkgs/applications/misc/snowsql/darwin.nix
new file mode 100644
index 000000000000..9ffc4370210b
--- /dev/null
+++ b/pkgs/applications/misc/snowsql/darwin.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  cpio,
+  gzip,
+  unar,
+  darwin,
+  zlib,
+  version,
+  meta,
+  pname,
+}: let
+  arch =
+    if stdenv.isAarch64
+    then "arm64"
+    else "x86_64";
+in
+  stdenv.mkDerivation rec {
+    inherit pname version meta;
+    dontStrip = true;
+
+    src = fetchurl {
+      url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor version}/darwin_${arch}/snowsql-${version}-darwin_${arch}.pkg";
+      sha256 =
+        if arch == "arm64"
+        then "acb2096b87466f0fdbff544d9f64feafc23cbee1bdf963e84b9658511ade9536"
+        else "9727c07fc11b1d8adf4a4eb0b5b996d82cd3d9da191a86f4c7b772726f8e5e92";
+    };
+
+    nativeBuildInputs = [unar cpio unzip gzip zlib];
+
+    unpackPhase = ''
+      unar $src
+    '';
+
+    buildPhase = ''
+      cd *snowsql-${version}-darwin_${arch}
+      cat snowsql-darwin.pkg/Payload | gzip -d | cpio -idmv
+      unzip SnowSQL.app/Contents/MacOS/snowsql-${version}-darwin_${arch}.zip -d zipped-content
+    '';
+
+    installPhase = ''
+      mkdir -p $out/bin
+      cp -r zipped-content/* $out/bin/
+    '';
+
+    postFixup =
+      if arch == "arm64"
+      then ''
+        install_name_tool -change /usr/lib/libSystem.B.dylib ${darwin.Libsystem}/lib/libSystem.B.dylib $out/bin/snowsql
+        install_name_tool -change /usr/lib/libz.1.dylib ${zlib}/lib/libz.1.dylib $out/bin/snowsql
+      ''
+      else "";
+  }
diff --git a/pkgs/applications/misc/snowsql/default.nix b/pkgs/applications/misc/snowsql/default.nix
index 677f33d267b7..7cf50e92609c 100644
--- a/pkgs/applications/misc/snowsql/default.nix
+++ b/pkgs/applications/misc/snowsql/default.nix
@@ -1,49 +1,20 @@
-{ lib
-, stdenv
-, fetchurl
-, rpmextract
-, patchelf
-, makeWrapper
-, openssl
-, libxcrypt-legacy
-}:
-
-stdenv.mkDerivation rec {
+{
+  stdenv,
+  callPackage,
+  lib,
+}: let
   pname = "snowsql";
   version = "1.3.0";
-
-  src = fetchurl {
-    url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor version}/linux_x86_64/snowflake-snowsql-${version}-1.x86_64.rpm";
-    sha256 = "sha256-KKCCj+pIwWhuzOuxljQ8Y11mAwD/GONspbXuPAMBdhE=";
-  };
-
-  nativeBuildInputs = [ rpmextract makeWrapper ];
-
-  libPath = lib.makeLibraryPath [ openssl libxcrypt-legacy ];
-
-  buildCommand = ''
-    mkdir -p $out/bin/
-    cd $out
-    rpmextract $src
-    rm -R usr/bin
-    mv usr/* $out
-    rmdir usr
-
-    ${patchelf}/bin/patchelf \
-      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-        lib64/snowflake/snowsql/snowsql
-
-    makeWrapper $out/lib64/snowflake/snowsql/snowsql $out/bin/snowsql \
-      --set LD_LIBRARY_PATH "${libPath}":"${placeholder "out"}"/lib64/snowflake/snowsql \
-  '';
-
   meta = with lib; {
     description = "Command line client for the Snowflake database";
     homepage = "https://www.snowflake.com";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = with sourceTypes; [binaryNativeCode];
     license = licenses.unfree;
-    maintainers = with maintainers; [ andehen ];
-    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [andehen];
+    platforms = ["x86_64-linux" "x86_64-darwin" "aarch64-darwin"];
     mainProgram = "snowsql";
   };
-}
+in
+  if stdenv.isDarwin
+  then callPackage ./darwin.nix {inherit pname version meta;}
+  else callPackage ./linux.nix {inherit pname version meta;}
diff --git a/pkgs/applications/misc/snowsql/linux.nix b/pkgs/applications/misc/snowsql/linux.nix
new file mode 100644
index 000000000000..b5689705b4d6
--- /dev/null
+++ b/pkgs/applications/misc/snowsql/linux.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  rpmextract,
+  makeWrapper,
+  openssl,
+  libxcrypt-legacy,
+  zlib,
+  version,
+  pname,
+  meta,
+}:
+stdenv.mkDerivation rec {
+  inherit pname version meta;
+  src = fetchurl {
+    url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor version}/linux_x86_64/snowflake-snowsql-${version}-1.x86_64.rpm";
+    sha256 = "28a0828fea48c1686eccebb196343c635d660300ff18e36ca5b5ee3c03017611";
+  };
+
+  nativeBuildInputs = [rpmextract makeWrapper];
+
+  unpackPhase = ''
+    rpmextract $src
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin/
+    mkdir -p $out/lib/
+    mv usr/lib64/snowflake/snowsql/* $out/lib/
+  '';
+
+  libPath = lib.makeLibraryPath [openssl libxcrypt-legacy zlib];
+
+  preFixup = ''
+    patchelf \
+      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+        $out/lib/snowsql
+  '';
+
+  postFixup = ''
+    makeWrapper $out/lib/snowsql $out/bin/snowsql \
+      --set LD_LIBRARY_PATH "${libPath}":"$out/lib"
+  '';
+}
