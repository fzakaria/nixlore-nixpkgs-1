From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ombi: Migrate to by-name
Date: Thu, 08 May 2025 18:22:29 +0000
Message-ID: <405318.patch.2e10f26351d3@nixpkgs.nixlore.dev>
In-Reply-To: <405318@nixpkgs.nixlore.dev>
References: <405318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405318/commits/2e10f26351d347e0aeb205555a1116273c7f3984
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/ombi/package.nix | 95 ++++++++++++++++++++++++++++++++
 pkgs/by-name/om/ombi/update.sh   | 42 ++++++++++++++
 pkgs/servers/ombi/default.nix    | 95 --------------------------------
 pkgs/servers/ombi/update.sh      | 42 --------------
 pkgs/top-level/all-packages.nix  |  2 -
 5 files changed, 137 insertions(+), 139 deletions(-)
 create mode 100644 pkgs/by-name/om/ombi/package.nix
 create mode 100755 pkgs/by-name/om/ombi/update.sh
 delete mode 100644 pkgs/servers/ombi/default.nix
 delete mode 100755 pkgs/servers/ombi/update.sh

diff --git a/pkgs/by-name/om/ombi/package.nix b/pkgs/by-name/om/ombi/package.nix
new file mode 100644
index 000000000000..35097500bf0a
--- /dev/null
+++ b/pkgs/by-name/om/ombi/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  autoPatchelfHook,
+  fixDarwinDylibNames,
+  zlib,
+  krb5,
+  openssl,
+  icu,
+  nixosTests,
+}:
+
+let
+  os = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
+  arch =
+    {
+      x86_64-linux = "x64";
+      aarch64-linux = "arm64";
+      x86_64-darwin = "x64";
+    }
+    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  hash =
+    {
+      x64-linux_hash = "sha256-5pnHuYjT+O/mlGC+arIofwlAwOWOzyYa4/jK+fstkHs=";
+      arm64-linux_hash = "sha256-yBZQuTNPIPCa2LqaRd9rFinJpPvJraAe4xo09mt8RD8=";
+      x64-osx_hash = "sha256-VZTFsjB08/plpwv0ErwHbyIiSBGxsXAz92X2AdACN1E=";
+    }
+    ."${arch}-${os}_hash";
+
+in
+stdenv.mkDerivation rec {
+  pname = "ombi";
+  version = "4.47.1";
+
+  src = fetchurl {
+    url = "https://github.com/Ombi-app/Ombi/releases/download/v${version}/${os}-${arch}.tar.gz";
+    sha256 = hash;
+  };
+
+  sourceRoot = "source";
+
+  unpackPhase = ''
+    runHook preUnpack
+    mkdir -p "$sourceRoot"
+    tar xf $src --directory="$sourceRoot"
+    runHook postUnpack
+  '';
+
+  nativeBuildInputs =
+    [ makeWrapper ]
+    ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
+    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+
+  propagatedBuildInputs = [
+    stdenv.cc.cc
+    zlib
+    krb5
+  ];
+
+  installPhase = ''
+    mkdir -p $out/{bin,share/${pname}-${version}}
+    cp -r * $out/share/${pname}-${version}
+
+    makeWrapper $out/share/${pname}-${version}/Ombi $out/bin/Ombi \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          openssl
+          icu
+        ]
+      } \
+      --chdir "$out/share/${pname}-${version}"
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests.smoke-test = nixosTests.ombi;
+  };
+
+  meta = with lib; {
+    description = "Self-hosted web application that automatically gives your shared Plex or Emby users the ability to request content by themselves";
+    homepage = "https://ombi.io/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ woky ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+    ];
+    mainProgram = "Ombi";
+  };
+}
diff --git a/pkgs/by-name/om/ombi/update.sh b/pkgs/by-name/om/ombi/update.sh
new file mode 100755
index 000000000000..9b49180b6f11
--- /dev/null
+++ b/pkgs/by-name/om/ombi/update.sh
@@ -0,0 +1,42 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused nix-prefetch jq
+
+set -e
+
+dirname="$(dirname "$0")"
+
+updateHash()
+{
+    version=$1
+    arch=$2
+    os=$3
+
+    hashKey="${arch}-${os}_hash"
+
+    url="https://github.com/Ombi-app/Ombi/releases/download/v$version/$os-$arch.tar.gz"
+    hash=$(nix-prefetch-url --type sha256 $url)
+    sriHash="$(nix hash to-sri --type sha256 $hash)"
+
+    sed -i "s|$hashKey = \"[a-zA-Z0-9\/+-=]*\";|$hashKey = \"$sriHash\";|g" "$dirname/default.nix"
+}
+
+updateVersion()
+{
+    sed -i "s/version = \"[0-9.]*\";/version = \"$1\";/g" "$dirname/default.nix"
+}
+
+currentVersion=$(cd $dirname && nix eval --raw -f ../../.. ombi.version)
+
+latestTag=$(curl https://api.github.com/repos/Ombi-App/Ombi/releases/latest | jq -r ".tag_name")
+latestVersion="$(expr $latestTag : 'v\(.*\)')"
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "Ombi is up-to-date: ${currentVersion}"
+    exit 0
+fi
+
+updateVersion $latestVersion
+
+updateHash $latestVersion x64 linux
+updateHash $latestVersion arm64 linux
+updateHash $latestVersion x64 osx
diff --git a/pkgs/servers/ombi/default.nix b/pkgs/servers/ombi/default.nix
deleted file mode 100644
index 35097500bf0a..000000000000
--- a/pkgs/servers/ombi/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  autoPatchelfHook,
-  fixDarwinDylibNames,
-  zlib,
-  krb5,
-  openssl,
-  icu,
-  nixosTests,
-}:
-
-let
-  os = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
-  arch =
-    {
-      x86_64-linux = "x64";
-      aarch64-linux = "arm64";
-      x86_64-darwin = "x64";
-    }
-    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  hash =
-    {
-      x64-linux_hash = "sha256-5pnHuYjT+O/mlGC+arIofwlAwOWOzyYa4/jK+fstkHs=";
-      arm64-linux_hash = "sha256-yBZQuTNPIPCa2LqaRd9rFinJpPvJraAe4xo09mt8RD8=";
-      x64-osx_hash = "sha256-VZTFsjB08/plpwv0ErwHbyIiSBGxsXAz92X2AdACN1E=";
-    }
-    ."${arch}-${os}_hash";
-
-in
-stdenv.mkDerivation rec {
-  pname = "ombi";
-  version = "4.47.1";
-
-  src = fetchurl {
-    url = "https://github.com/Ombi-app/Ombi/releases/download/v${version}/${os}-${arch}.tar.gz";
-    sha256 = hash;
-  };
-
-  sourceRoot = "source";
-
-  unpackPhase = ''
-    runHook preUnpack
-    mkdir -p "$sourceRoot"
-    tar xf $src --directory="$sourceRoot"
-    runHook postUnpack
-  '';
-
-  nativeBuildInputs =
-    [ makeWrapper ]
-    ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
-    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
-
-  propagatedBuildInputs = [
-    stdenv.cc.cc
-    zlib
-    krb5
-  ];
-
-  installPhase = ''
-    mkdir -p $out/{bin,share/${pname}-${version}}
-    cp -r * $out/share/${pname}-${version}
-
-    makeWrapper $out/share/${pname}-${version}/Ombi $out/bin/Ombi \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          openssl
-          icu
-        ]
-      } \
-      --chdir "$out/share/${pname}-${version}"
-  '';
-
-  passthru = {
-    updateScript = ./update.sh;
-    tests.smoke-test = nixosTests.ombi;
-  };
-
-  meta = with lib; {
-    description = "Self-hosted web application that automatically gives your shared Plex or Emby users the ability to request content by themselves";
-    homepage = "https://ombi.io/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ woky ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "x86_64-darwin"
-    ];
-    mainProgram = "Ombi";
-  };
-}
diff --git a/pkgs/servers/ombi/update.sh b/pkgs/servers/ombi/update.sh
deleted file mode 100755
index 9b49180b6f11..000000000000
--- a/pkgs/servers/ombi/update.sh
+++ /dev/null
@@ -1,42 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused nix-prefetch jq
-
-set -e
-
-dirname="$(dirname "$0")"
-
-updateHash()
-{
-    version=$1
-    arch=$2
-    os=$3
-
-    hashKey="${arch}-${os}_hash"
-
-    url="https://github.com/Ombi-app/Ombi/releases/download/v$version/$os-$arch.tar.gz"
-    hash=$(nix-prefetch-url --type sha256 $url)
-    sriHash="$(nix hash to-sri --type sha256 $hash)"
-
-    sed -i "s|$hashKey = \"[a-zA-Z0-9\/+-=]*\";|$hashKey = \"$sriHash\";|g" "$dirname/default.nix"
-}
-
-updateVersion()
-{
-    sed -i "s/version = \"[0-9.]*\";/version = \"$1\";/g" "$dirname/default.nix"
-}
-
-currentVersion=$(cd $dirname && nix eval --raw -f ../../.. ombi.version)
-
-latestTag=$(curl https://api.github.com/repos/Ombi-App/Ombi/releases/latest | jq -r ".tag_name")
-latestVersion="$(expr $latestTag : 'v\(.*\)')"
-
-if [[ "$currentVersion" == "$latestVersion" ]]; then
-    echo "Ombi is up-to-date: ${currentVersion}"
-    exit 0
-fi
-
-updateVersion $latestVersion
-
-updateHash $latestVersion x64 linux
-updateHash $latestVersion arm64 linux
-updateHash $latestVersion x64 osx
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98db1754b3cd..709ce70bb12c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3990,8 +3990,6 @@ with pkgs;
 
   olive-editor = qt6Packages.callPackage ../applications/video/olive-editor { };
 
-  ombi = callPackage ../servers/ombi { };
-
   ome_zarr = with python3Packages; toPythonApplication ome-zarr;
 
   onlykey = callPackage ../tools/security/onlykey { node_webkit = nwjs; };
