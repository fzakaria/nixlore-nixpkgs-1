From: "CodeRadu" <47945947+CodeRadu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] flipperzero-toolchain: moved to by-name/fl/flipperzero-toolchain
Date: Sat, 23 Mar 2024 13:23:46 +0000
Message-ID: <298361.patch.ff8b53296996@nixpkgs.nixlore.dev>
In-Reply-To: <298361@nixpkgs.nixlore.dev>
References: <298361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298361/commits/ff8b532969962ebb4f30570c92c65824d3a2c589
X-GitHub-Login: CodeRadu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  4 ++
 .../fl/flipperzero-toolchain/package.nix      | 44 +++++++++++++++++++
 .../misc/flipperzero-toolchain/default.nix    | 44 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 48 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/fl/flipperzero-toolchain/package.nix
 delete mode 100644 pkgs/development/tools/misc/flipperzero-toolchain/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 63cd64998b0a..3a4d901e7bc4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3753,6 +3753,10 @@
     email = "jupiter@m.rdis.dev";
     name = "Scott Little";
   };
+  CodeRadu = {
+    github = "CodeRadu";
+    githubId = 47945947;
+  };
   codifryed = {
     email = "gb@guyboldon.com";
     name = "Guy Boldon";
diff --git a/pkgs/by-name/fl/flipperzero-toolchain/package.nix b/pkgs/by-name/fl/flipperzero-toolchain/package.nix
new file mode 100644
index 000000000000..de4279018dcb
--- /dev/null
+++ b/pkgs/by-name/fl/flipperzero-toolchain/package.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, fetchurl, autoPatchelfHook, libgcc, libnsl, libxcrypt }:
+
+stdenv.mkDerivation rec {
+  pname = "flipperzero-toolchain";
+  version = "33";
+
+  src = fetchurl {
+    url = "https://update.flipperzero.one/builds/toolchain/gcc-arm-none-eabi-12.3-x86_64-linux-flipper-${version}.tar.gz";
+    sha256 = "1w9b6d0jglldmgaajczpn8f2i8brpwfwlzgsddxnqb0pk5hhs0jr";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    libgcc
+    stdenv.cc.cc.lib # for libstdc++.so.6
+    libnsl
+    libxcrypt
+  ];
+
+  sourceRoot = ".";
+
+  shellHook = ''
+    export FBT_TOOLCHAIN_PATH=$out/opt/flipperzero-toolchain
+  '';
+
+  installPhase = ''
+    mkdir -p $out/opt/flipperzero-toolchain/toolchain/x86_64-linux
+    cp -r gcc-arm-none-eabi-12.3-x86_64-linux-flipper/* $out/opt/flipperzero-toolchain/toolchain/x86_64-linux
+    cp -L ${libnsl}/lib/libnsl.so.3 $out/opt/flipperzero-toolchain/toolchain/x86_64-linux/lib/libnsl.so.2
+    cp -L ${libxcrypt}/lib/libcrypt.so.2 $out/opt/flipperzero-toolchain/toolchain/x86_64-linux/lib/libcrypt.so.1
+    ln -sf $out/opt/flipperzero-toolchain/toolchain/x86_64-linux $out/opt/flipperzero-toolchain/toolchain/current
+  '';
+
+  meta = with lib; {
+    description = "Toolchain for the flipperzero";
+    homepage = "https://github.com/flipperdevices/flipperzero-toolchain";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ CodeRadu ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/misc/flipperzero-toolchain/default.nix b/pkgs/development/tools/misc/flipperzero-toolchain/default.nix
deleted file mode 100644
index de4279018dcb..000000000000
--- a/pkgs/development/tools/misc/flipperzero-toolchain/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, stdenv, fetchurl, autoPatchelfHook, libgcc, libnsl, libxcrypt }:
-
-stdenv.mkDerivation rec {
-  pname = "flipperzero-toolchain";
-  version = "33";
-
-  src = fetchurl {
-    url = "https://update.flipperzero.one/builds/toolchain/gcc-arm-none-eabi-12.3-x86_64-linux-flipper-${version}.tar.gz";
-    sha256 = "1w9b6d0jglldmgaajczpn8f2i8brpwfwlzgsddxnqb0pk5hhs0jr";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    libgcc
-    stdenv.cc.cc.lib # for libstdc++.so.6
-    libnsl
-    libxcrypt
-  ];
-
-  sourceRoot = ".";
-
-  shellHook = ''
-    export FBT_TOOLCHAIN_PATH=$out/opt/flipperzero-toolchain
-  '';
-
-  installPhase = ''
-    mkdir -p $out/opt/flipperzero-toolchain/toolchain/x86_64-linux
-    cp -r gcc-arm-none-eabi-12.3-x86_64-linux-flipper/* $out/opt/flipperzero-toolchain/toolchain/x86_64-linux
-    cp -L ${libnsl}/lib/libnsl.so.3 $out/opt/flipperzero-toolchain/toolchain/x86_64-linux/lib/libnsl.so.2
-    cp -L ${libxcrypt}/lib/libcrypt.so.2 $out/opt/flipperzero-toolchain/toolchain/x86_64-linux/lib/libcrypt.so.1
-    ln -sf $out/opt/flipperzero-toolchain/toolchain/x86_64-linux $out/opt/flipperzero-toolchain/toolchain/current
-  '';
-
-  meta = with lib; {
-    description = "Toolchain for the flipperzero";
-    homepage = "https://github.com/flipperdevices/flipperzero-toolchain";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ CodeRadu ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a13832ebcd9..6e24e003d6b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16151,8 +16151,6 @@ with pkgs;
 
   remarkable2-toolchain = callPackage ../development/tools/misc/remarkable/remarkable2-toolchain { };
 
-  flipperzero-toolchain = callPackage ../development/tools/misc/flipperzero-toolchain { };
-
   spicedb     = callPackage ../servers/spicedb { };
   spicedb-zed = callPackage ../servers/spicedb/zed.nix { };
 
