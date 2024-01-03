From: "TrueBad0ur" <pieceofcakecupofcoffee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] Renamed default.nix to package.nix
Date: Wed, 03 Jan 2024 21:07:17 +0000
Message-ID: <278570.patch.7d4cb7352586@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/7d4cb73525866d443ba21ce9e30f25fd73d4ab98
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rogauracore/default.nix | 53 -------------------------
 pkgs/by-name/ro/rogauracore/package.nix | 53 +++++++++++++++++++++++++
 2 files changed, 53 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/ro/rogauracore/default.nix
 create mode 100644 pkgs/by-name/ro/rogauracore/package.nix

diff --git a/pkgs/by-name/ro/rogauracore/default.nix b/pkgs/by-name/ro/rogauracore/default.nix
deleted file mode 100644
index b19ad38204f5..000000000000
--- a/pkgs/by-name/ro/rogauracore/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ lib, stdenv, fetchgit, libusb1, autoreconfHook }:
-
-stdenv.mkDerivation rec {
-  pname = "rogauracore";
-  version = "1.6.0";
-
-  src = fetchFromGitHub {
-    url = "https://github.com/wroberts/rogauracore";
-    rev = "a872431a59e47c1ab0b2a523e413723bdcd93a6e";
-    hash = "sha256-SeG6B9ksWH4/UjLq5yPncVMTYjqMOxOh2R3N0q29fQ0=";
-  };
-
-  buildInputs = [
-    libusb1
-    autoreconfHook
-    #pkgs.boost
-    #pkgs.cmake
-  ];
-
-  configurePhase = ''
-    runHook preConfigure
-
-    autoreconf -i
-    ./configure
-
-    runHook postConfigure
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    make
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    mv rogauracore $out/bin
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Linux-compatible open-source libusb implementation similar to the ROG Aura Core software";
-    homepage = "https://github.com/wroberts/rogauracore";
-    maintainers = [ "truebad0ur" ];
-    licenses = licenses.mit;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ro/rogauracore/package.nix b/pkgs/by-name/ro/rogauracore/package.nix
new file mode 100644
index 000000000000..b19ad38204f5
--- /dev/null
+++ b/pkgs/by-name/ro/rogauracore/package.nix
@@ -0,0 +1,53 @@
+{ lib, stdenv, fetchgit, libusb1, autoreconfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "rogauracore";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    url = "https://github.com/wroberts/rogauracore";
+    rev = "a872431a59e47c1ab0b2a523e413723bdcd93a6e";
+    hash = "sha256-SeG6B9ksWH4/UjLq5yPncVMTYjqMOxOh2R3N0q29fQ0=";
+  };
+
+  buildInputs = [
+    libusb1
+    autoreconfHook
+    #pkgs.boost
+    #pkgs.cmake
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    autoreconf -i
+    ./configure
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    make
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mv rogauracore $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Linux-compatible open-source libusb implementation similar to the ROG Aura Core software";
+    homepage = "https://github.com/wroberts/rogauracore";
+    maintainers = [ "truebad0ur" ];
+    licenses = licenses.mit;
+    platforms = platforms.linux;
+  };
+}
