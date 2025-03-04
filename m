From: "Pim Kunis" <pim@kunis.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prowlarr: move to pkgs/by-name
Date: Tue, 04 Mar 2025 13:53:48 +0000
Message-ID: <387016.patch.3618aeee8fcb@nixpkgs.nixlore.dev>
In-Reply-To: <387016@nixpkgs.nixlore.dev>
References: <387016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387016/commits/3618aeee8fcb983a3bd70aa8288bd97ea035b96d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 010dba88d4e9a3186213d0f54c0bf91de65073d9)
---
 pkgs/by-name/pr/prowlarr/package.nix | 74 ++++++++++++++++++++++++++++
 pkgs/by-name/pr/prowlarr/update.sh   | 45 +++++++++++++++++
 pkgs/servers/prowlarr/default.nix    | 74 ----------------------------
 pkgs/servers/prowlarr/update.sh      | 45 -----------------
 pkgs/top-level/all-packages.nix      |  2 -
 5 files changed, 119 insertions(+), 121 deletions(-)
 create mode 100644 pkgs/by-name/pr/prowlarr/package.nix
 create mode 100755 pkgs/by-name/pr/prowlarr/update.sh
 delete mode 100644 pkgs/servers/prowlarr/default.nix
 delete mode 100755 pkgs/servers/prowlarr/update.sh

diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
new file mode 100644
index 000000000000..fdddc1aee248
--- /dev/null
+++ b/pkgs/by-name/pr/prowlarr/package.nix
@@ -0,0 +1,74 @@
+{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, icu, dotnet-runtime, openssl, nixosTests, zlib }:
+
+let
+  pname = "prowlarr";
+
+  unsupported = throw "Unsupported system ${stdenv.hostPlatform.system} for ${pname}";
+
+  os =
+    if stdenv.hostPlatform.isDarwin then
+      "osx"
+    else if stdenv.hostPlatform.isLinux then
+      "linux"
+    else
+      unsupported;
+
+  arch = {
+    aarch64-darwin = "arm64";
+    aarch64-linux = "arm64";
+    x86_64-darwin = "x64";
+    x86_64-linux = "x64";
+  }.${stdenv.hostPlatform.system} or unsupported;
+
+  hash = {
+    aarch64-darwin = "sha256-N5BDsx9iunG5qUau6gJvdSFscPkNe5/35zMMfsvM+eE=";
+    aarch64-linux = "sha256-cqSakzwokb4ym8852MYsoyAV3vS9eSyU4/xhHPtsD4o=";
+    x86_64-darwin = "sha256-2x4k5c1HdNFzDmoEsrrQ3+s41+3wukSMJPHZJJKd/eE=";
+    x86_64-linux = "sha256-OqZo+kFMTSklwPlj2hr7sAOXCh0HvqbeXWzfmScWXKU=";
+  }.${stdenv.hostPlatform.system} or unsupported;
+
+in stdenv.mkDerivation rec {
+  inherit pname;
+  version = "1.29.2.4915";
+
+  src = fetchurl {
+    url = "https://github.com/Prowlarr/Prowlarr/releases/download/v${version}/Prowlarr.master.${version}.${os}-core-${arch}.tar.gz";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share/${pname}-${version}}
+    cp -r * $out/share/${pname}-${version}/.
+
+    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/Prowlarr \
+      --add-flags "$out/share/${pname}-${version}/Prowlarr.dll" \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
+        curl sqlite libmediainfo mono openssl icu zlib ]}
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests.smoke-test = nixosTests.prowlarr;
+  };
+
+  meta = with lib; {
+    description = "Indexer manager/proxy built on the popular arr .net/reactjs base stack";
+    homepage = "https://wiki.servarr.com/prowlarr";
+    changelog = "https://github.com/Prowlarr/Prowlarr/releases/tag/v${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ ];
+    mainProgram = "Prowlarr";
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/pr/prowlarr/update.sh b/pkgs/by-name/pr/prowlarr/update.sh
new file mode 100755
index 000000000000..17fcde224089
--- /dev/null
+++ b/pkgs/by-name/pr/prowlarr/update.sh
@@ -0,0 +1,45 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused nix-prefetch jq
+
+set -eou pipefail
+
+dirname="$(dirname "$0")"
+
+updateHash()
+{
+    # nixos
+    version=$1
+    system=$2
+
+    # prowlarr
+    arch=$3
+    os=$4
+
+    url="https://github.com/Prowlarr/Prowlarr/releases/download/v$version/Prowlarr.master.$version.$os-core-$arch.tar.gz"
+    hash=$(nix-prefetch-url --type sha256 $url)
+    sriHash="$(nix hash to-sri --type sha256 $hash)"
+
+    sed -i "s|$system = \"sha256-[a-zA-Z0-9\/+-=]*\";|$system = \"$sriHash\";|g" "$dirname/package.nix"
+}
+
+updateVersion()
+{
+    sed -i "s/version = \"[0-9.]*\";/version = \"$1\";/g" "$dirname/package.nix"
+}
+
+currentVersion=$(cd $dirname && nix eval --raw -f ../../../.. prowlarr.version)
+
+latestTag=$(curl https://api.github.com/repos/Prowlarr/Prowlarr/releases/latest | jq -r ".tag_name")
+latestVersion="$(expr $latestTag : 'v\(.*\)')"
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "Prowlarr is up-to-date: ${currentVersion}"
+    exit 0
+fi
+
+updateVersion $latestVersion
+
+updateHash $latestVersion aarch64-darwin arm64 osx
+updateHash $latestVersion aarch64-linux arm64 linux
+updateHash $latestVersion x86_64-darwin x64 osx
+updateHash $latestVersion x86_64-linux x64 linux
diff --git a/pkgs/servers/prowlarr/default.nix b/pkgs/servers/prowlarr/default.nix
deleted file mode 100644
index fdddc1aee248..000000000000
--- a/pkgs/servers/prowlarr/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, icu, dotnet-runtime, openssl, nixosTests, zlib }:
-
-let
-  pname = "prowlarr";
-
-  unsupported = throw "Unsupported system ${stdenv.hostPlatform.system} for ${pname}";
-
-  os =
-    if stdenv.hostPlatform.isDarwin then
-      "osx"
-    else if stdenv.hostPlatform.isLinux then
-      "linux"
-    else
-      unsupported;
-
-  arch = {
-    aarch64-darwin = "arm64";
-    aarch64-linux = "arm64";
-    x86_64-darwin = "x64";
-    x86_64-linux = "x64";
-  }.${stdenv.hostPlatform.system} or unsupported;
-
-  hash = {
-    aarch64-darwin = "sha256-N5BDsx9iunG5qUau6gJvdSFscPkNe5/35zMMfsvM+eE=";
-    aarch64-linux = "sha256-cqSakzwokb4ym8852MYsoyAV3vS9eSyU4/xhHPtsD4o=";
-    x86_64-darwin = "sha256-2x4k5c1HdNFzDmoEsrrQ3+s41+3wukSMJPHZJJKd/eE=";
-    x86_64-linux = "sha256-OqZo+kFMTSklwPlj2hr7sAOXCh0HvqbeXWzfmScWXKU=";
-  }.${stdenv.hostPlatform.system} or unsupported;
-
-in stdenv.mkDerivation rec {
-  inherit pname;
-  version = "1.29.2.4915";
-
-  src = fetchurl {
-    url = "https://github.com/Prowlarr/Prowlarr/releases/download/v${version}/Prowlarr.master.${version}.${os}-core-${arch}.tar.gz";
-    inherit hash;
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{bin,share/${pname}-${version}}
-    cp -r * $out/share/${pname}-${version}/.
-
-    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/Prowlarr \
-      --add-flags "$out/share/${pname}-${version}/Prowlarr.dll" \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
-        curl sqlite libmediainfo mono openssl icu zlib ]}
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = ./update.sh;
-    tests.smoke-test = nixosTests.prowlarr;
-  };
-
-  meta = with lib; {
-    description = "Indexer manager/proxy built on the popular arr .net/reactjs base stack";
-    homepage = "https://wiki.servarr.com/prowlarr";
-    changelog = "https://github.com/Prowlarr/Prowlarr/releases/tag/v${version}";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ ];
-    mainProgram = "Prowlarr";
-    platforms = [
-      "aarch64-darwin"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "x86_64-linux"
-    ];
-  };
-}
diff --git a/pkgs/servers/prowlarr/update.sh b/pkgs/servers/prowlarr/update.sh
deleted file mode 100755
index 883f299d9aa0..000000000000
--- a/pkgs/servers/prowlarr/update.sh
+++ /dev/null
@@ -1,45 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused nix-prefetch jq
-
-set -eou pipefail
-
-dirname="$(dirname "$0")"
-
-updateHash()
-{
-    # nixos
-    version=$1
-    system=$2
-
-    # prowlarr
-    arch=$3
-    os=$4
-
-    url="https://github.com/Prowlarr/Prowlarr/releases/download/v$version/Prowlarr.master.$version.$os-core-$arch.tar.gz"
-    hash=$(nix-prefetch-url --type sha256 $url)
-    sriHash="$(nix hash to-sri --type sha256 $hash)"
-
-    sed -i "s|$system = \"sha256-[a-zA-Z0-9\/+-=]*\";|$system = \"$sriHash\";|g" "$dirname/default.nix"
-}
-
-updateVersion()
-{
-    sed -i "s/version = \"[0-9.]*\";/version = \"$1\";/g" "$dirname/default.nix"
-}
-
-currentVersion=$(cd $dirname && nix eval --raw -f ../../.. prowlarr.version)
-
-latestTag=$(curl https://api.github.com/repos/Prowlarr/Prowlarr/releases/latest | jq -r ".tag_name")
-latestVersion="$(expr $latestTag : 'v\(.*\)')"
-
-if [[ "$currentVersion" == "$latestVersion" ]]; then
-    echo "Prowlarr is up-to-date: ${currentVersion}"
-    exit 0
-fi
-
-updateVersion $latestVersion
-
-updateHash $latestVersion aarch64-darwin arm64 osx
-updateHash $latestVersion aarch64-linux arm64 linux
-updateHash $latestVersion x86_64-darwin x64 osx
-updateHash $latestVersion x86_64-linux x64 linux
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 182c10e7ad39..f4ec88ea4294 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5058,8 +5058,6 @@ with pkgs;
   mpi = openmpi; # this attribute should used to build MPI applications
   openmodelica = recurseIntoAttrs (callPackage ../applications/science/misc/openmodelica {});
 
-  prowlarr = callPackage ../servers/prowlarr { };
-
   qarte = libsForQt5.callPackage ../applications/video/qarte { };
 
   qdrant = darwin.apple_sdk_11_0.callPackage ../servers/search/qdrant {
