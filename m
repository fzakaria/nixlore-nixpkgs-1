From: "Anders Asheim Hennum" <754494+andehen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Apply suggestions from review
Date: Sun, 16 Jun 2024 17:29:57 +0000
Message-ID: <320328.patch.e81b90e629d9@nixpkgs.nixlore.dev>
In-Reply-To: <320328@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328/commits/e81b90e629d9032ba2e34df4973ffed3d4493f83
X-GitHub-Login: andehen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/snowsql/darwin.nix  | 75 +++++++++++-----------
 pkgs/applications/misc/snowsql/default.nix | 22 ++++---
 pkgs/applications/misc/snowsql/linux.nix   | 22 ++++---
 3 files changed, 65 insertions(+), 54 deletions(-)

diff --git a/pkgs/applications/misc/snowsql/darwin.nix b/pkgs/applications/misc/snowsql/darwin.nix
index 9ffc4370210b..05c2b1c8fcb2 100644
--- a/pkgs/applications/misc/snowsql/darwin.nix
+++ b/pkgs/applications/misc/snowsql/darwin.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   unzip,
   cpio,
@@ -11,46 +11,45 @@
   version,
   meta,
   pname,
-}: let
-  arch =
-    if stdenv.isAarch64
-    then "arm64"
-    else "x86_64";
-in
-  stdenv.mkDerivation rec {
-    inherit pname version meta;
-    dontStrip = true;
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit pname version meta;
+  dontStrip = true;
 
-    src = fetchurl {
-      url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor version}/darwin_${arch}/snowsql-${version}-darwin_${arch}.pkg";
-      sha256 =
-        if arch == "arm64"
-        then "acb2096b87466f0fdbff544d9f64feafc23cbee1bdf963e84b9658511ade9536"
-        else "9727c07fc11b1d8adf4a4eb0b5b996d82cd3d9da191a86f4c7b772726f8e5e92";
-    };
+  src = fetchurl {
+    url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor finalAttrs.version}/darwin_${stdenvNoCC.hostPlatform.darwinArch}/snowsql-${finalAttrs.version}-darwin_${stdenvNoCC.hostPlatform.darwinArch}.pkg";
+    sha256 =
+      if stdenvNoCC.isAarch64 then
+        "acb2096b87466f0fdbff544d9f64feafc23cbee1bdf963e84b9658511ade9536"
+      else
+        "9727c07fc11b1d8adf4a4eb0b5b996d82cd3d9da191a86f4c7b772726f8e5e92";
+  };
 
-    nativeBuildInputs = [unar cpio unzip gzip zlib];
+  nativeBuildInputs = [
+    unar
+    cpio
+    unzip
+    gzip
+    zlib
+  ];
 
-    unpackPhase = ''
-      unar $src
-    '';
+  unpackPhase = ''
+    unar $src
+  '';
 
-    buildPhase = ''
-      cd *snowsql-${version}-darwin_${arch}
-      cat snowsql-darwin.pkg/Payload | gzip -d | cpio -idmv
-      unzip SnowSQL.app/Contents/MacOS/snowsql-${version}-darwin_${arch}.zip -d zipped-content
-    '';
+  buildPhase = ''
+    cd *snowsql-${finalAttrs.version}-darwin_${stdenvNoCC.hostPlatform.darwinArch}
+    cat snowsql-darwin.pkg/Payload | gzip -d | cpio -idmv
+    unzip SnowSQL.app/Contents/MacOS/snowsql-${finalAttrs.version}-darwin_${stdenvNoCC.hostPlatform.darwinArch}.zip -d zipped-content
+  '';
 
-    installPhase = ''
-      mkdir -p $out/bin
-      cp -r zipped-content/* $out/bin/
-    '';
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r zipped-content/* $out/bin/
+  '';
 
-    postFixup =
-      if arch == "arm64"
-      then ''
-        install_name_tool -change /usr/lib/libSystem.B.dylib ${darwin.Libsystem}/lib/libSystem.B.dylib $out/bin/snowsql
-        install_name_tool -change /usr/lib/libz.1.dylib ${zlib}/lib/libz.1.dylib $out/bin/snowsql
-      ''
-      else "";
-  }
+  postFixup = lib.optionalString stdenvNoCC.isAarch64 ''
+    install_name_tool -change /usr/lib/libSystem.B.dylib ${darwin.Libsystem}/lib/libSystem.B.dylib $out/bin/snowsql
+    install_name_tool -change /usr/lib/libz.1.dylib ${zlib}/lib/libz.1.dylib $out/bin/snowsql
+  '';
+})
diff --git a/pkgs/applications/misc/snowsql/default.nix b/pkgs/applications/misc/snowsql/default.nix
index 7cf50e92609c..15cc1cc633a2 100644
--- a/pkgs/applications/misc/snowsql/default.nix
+++ b/pkgs/applications/misc/snowsql/default.nix
@@ -1,20 +1,26 @@
 {
-  stdenv,
+  stdenvNoCC,
   callPackage,
   lib,
-}: let
+}:
+let
   pname = "snowsql";
   version = "1.3.0";
   meta = with lib; {
     description = "Command line client for the Snowflake database";
     homepage = "https://www.snowflake.com";
-    sourceProvenance = with sourceTypes; [binaryNativeCode];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
-    maintainers = with maintainers; [andehen];
-    platforms = ["x86_64-linux" "x86_64-darwin" "aarch64-darwin"];
+    maintainers = with maintainers; [ andehen ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
     mainProgram = "snowsql";
   };
 in
-  if stdenv.isDarwin
-  then callPackage ./darwin.nix {inherit pname version meta;}
-  else callPackage ./linux.nix {inherit pname version meta;}
+if stdenvNoCC.isDarwin then
+  callPackage ./darwin.nix { inherit pname version meta; }
+else
+  callPackage ./linux.nix { inherit pname version meta; }
diff --git a/pkgs/applications/misc/snowsql/linux.nix b/pkgs/applications/misc/snowsql/linux.nix
index b5689705b4d6..d0de5aca55be 100644
--- a/pkgs/applications/misc/snowsql/linux.nix
+++ b/pkgs/applications/misc/snowsql/linux.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdevnNoCC,
   fetchurl,
   rpmextract,
   makeWrapper,
@@ -11,26 +11,32 @@
   pname,
   meta,
 }:
-stdenv.mkDerivation rec {
+stdevnNoCC.mkDerivation (finalAttrs: {
   inherit pname version meta;
   src = fetchurl {
-    url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor version}/linux_x86_64/snowflake-snowsql-${version}-1.x86_64.rpm";
+    url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor finalAttrs.version}/linux_x86_64/snowflake-snowsql-${finalAttrs.version}-1.x86_64.rpm";
     sha256 = "28a0828fea48c1686eccebb196343c635d660300ff18e36ca5b5ee3c03017611";
   };
 
-  nativeBuildInputs = [rpmextract makeWrapper];
+  nativeBuildInputs = [
+    rpmextract
+    makeWrapper
+  ];
 
   unpackPhase = ''
     rpmextract $src
   '';
 
   installPhase = ''
-    mkdir -p $out/bin/
-    mkdir -p $out/lib/
+    mkdir -p $out/{bin,lib}
     mv usr/lib64/snowflake/snowsql/* $out/lib/
   '';
 
-  libPath = lib.makeLibraryPath [openssl libxcrypt-legacy zlib];
+  libPath = lib.makeLibraryPath [
+    openssl
+    libxcrypt-legacy
+    zlib
+  ];
 
   preFixup = ''
     patchelf \
@@ -42,4 +48,4 @@ stdenv.mkDerivation rec {
     makeWrapper $out/lib/snowsql $out/bin/snowsql \
       --set LD_LIBRARY_PATH "${libPath}":"$out/lib"
   '';
-}
+})
