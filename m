From: "TrueBad0ur" <pieceofcakecupofcoffee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] Move to by-name
Date: Wed, 03 Jan 2024 21:07:15 +0000
Message-ID: <278570.patch.0df831a64f6f@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/0df831a64f6f2c5200195d8da6a1c167b82ffde1
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rogauracore/default.nix | 41 +++++++++++++++++++++++++
 pkgs/tools/misc/rogauracore/default.nix | 41 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 41 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/ro/rogauracore/default.nix
 delete mode 100644 pkgs/tools/misc/rogauracore/default.nix

diff --git a/pkgs/by-name/ro/rogauracore/default.nix b/pkgs/by-name/ro/rogauracore/default.nix
new file mode 100644
index 000000000000..8f545ecf7e3c
--- /dev/null
+++ b/pkgs/by-name/ro/rogauracore/default.nix
@@ -0,0 +1,41 @@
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
+    autoreconf -i
+    ./configure
+  '';
+
+  buildPhase = ''
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv rogauracore $out/bin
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
diff --git a/pkgs/tools/misc/rogauracore/default.nix b/pkgs/tools/misc/rogauracore/default.nix
deleted file mode 100644
index 8f545ecf7e3c..000000000000
--- a/pkgs/tools/misc/rogauracore/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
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
-    autoreconf -i
-    ./configure
-  '';
-
-  buildPhase = ''
-    make
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mv rogauracore $out/bin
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a688e8c6b610..ca7c5668d37e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38222,8 +38222,6 @@ with pkgs;
 
   rocksndiamonds = callPackage ../games/rocksndiamonds { };
 
-  rogauracore = callPackage ../tools/misc/rogauracore { };
-
   rott = callPackage ../games/rott { SDL = SDL_compat; };
 
   rott-shareware = rott.override {
