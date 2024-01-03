From: "TrueBad0ur" <pieceofcakecupofcoffee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] Add rogauracore package
Date: Wed, 03 Jan 2024 21:07:05 +0000
Message-ID: <278570.patch.dfb86ec9162c@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/dfb86ec9162cc19ea38275b5235e00231fac38fd
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rogauracore/default.nix | 41 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  6 ++--
 2 files changed, 44 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/tools/misc/rogauracore/default.nix

diff --git a/pkgs/tools/misc/rogauracore/default.nix b/pkgs/tools/misc/rogauracore/default.nix
new file mode 100644
index 000000000000..8c94f8c7f2ba
--- /dev/null
+++ b/pkgs/tools/misc/rogauracore/default.nix
@@ -0,0 +1,41 @@
+{ lib, stdenv, fetchgit, libusb1, autoreconfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "rogauracore";
+  version = "1.6.0";
+
+  src = fetchgit {
+    url = "https://github.com/wroberts/rogauracore";
+    rev = "a872431a59e47c1ab0b2a523e413723bdcd93a6e";
+    sha256 = "sha256-SeG6B9ksWH4/UjLq5yPncVMTYjqMOxOh2R3N0q29fQ0=";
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
+  meta = with stdenv.lib; {
+    description = "Linux-compatible open-source libusb implementation similar to the ROG Aura Core software";
+    homepage = "https://github.com/wroberts/rogauracore";
+    maintainers = [ "truebad0ur" ];
+    licenses = licenses.mit;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 939ef3b0819e..6748f5d4f3a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38222,9 +38222,9 @@ with pkgs;
 
   rili = callPackage ../games/rili { };
 
-  rogue = callPackage ../games/rogue {
-    ncurses = ncurses5;
-  };
+  rocksndiamonds = callPackage ../games/rocksndiamonds { };
+
+  rogauracore = callPackage ../tools/misc/rogauracore { };
 
   rocksndiamonds = callPackage ../games/rocksndiamonds { };
 
