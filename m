From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-qt: move to pkgs/by-name
Date: Sat, 04 May 2024 17:23:50 +0000
Message-ID: <309074.patch.a4de7e8a7d56@nixpkgs.nixlore.dev>
In-Reply-To: <309074@nixpkgs.nixlore.dev>
References: <309074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309074/commits/a4de7e8a7d5674531f43d089a4ca96379f1cf395
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/neovim/neovim-qt.nix | 44 -------------------
 pkgs/by-name/ne/neovim-qt/package.nix         | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 45 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/editors/neovim/neovim-qt.nix
 create mode 100644 pkgs/by-name/ne/neovim-qt/package.nix

diff --git a/pkgs/applications/editors/neovim/neovim-qt.nix b/pkgs/applications/editors/neovim/neovim-qt.nix
deleted file mode 100644
index 75067585653b..000000000000
--- a/pkgs/applications/editors/neovim/neovim-qt.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, mkDerivation, fetchFromGitHub, cmake, doxygen, msgpack, neovim, python3Packages, qtbase, qtsvg }:
-
-mkDerivation rec {
-  pname = "neovim-qt-unwrapped";
-  version = "0.2.18";
-
-  src = fetchFromGitHub {
-    owner  = "equalsraf";
-    repo   = "neovim-qt";
-    rev    = "v${version}";
-    sha256 = "sha256-BitFHHwL2aqBUpY/8eHaZIFvnDCeABC6w33Vmbx0z2g=";
-  };
-
-  cmakeFlags = [
-    "-DUSE_SYSTEM_MSGPACK=1"
-    "-DENABLE_TESTS=0"  # tests fail because xcb platform plugin is not found
-  ];
-
-  buildInputs = [
-    neovim.unwrapped # only used to generate help tags at build time
-    qtbase
-    qtsvg
-  ] ++ (with python3Packages; [
-    jinja2 python msgpack
-  ]);
-
-  nativeBuildInputs = [ cmake doxygen ];
-
-  preCheck = ''
-    # The GUI tests require a running X server, disable them
-    sed -i ../test/CMakeLists.txt -e '/^add_xtest_gui/d'
-  '';
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Neovim client library and GUI, in Qt5";
-    homepage = "https://github.com/equalsraf/neovim-qt";
-    license     = licenses.isc;
-    mainProgram = "nvim-qt";
-    maintainers = with maintainers; [ peterhoeg ];
-    inherit (neovim.meta) platforms;
-  };
-}
diff --git a/pkgs/by-name/ne/neovim-qt/package.nix b/pkgs/by-name/ne/neovim-qt/package.nix
new file mode 100644
index 000000000000..0c48b294dc38
--- /dev/null
+++ b/pkgs/by-name/ne/neovim-qt/package.nix
@@ -0,0 +1,44 @@
+{ lib, libsForQt5, fetchFromGitHub, cmake, doxygen, msgpack, neovim, python3Packages, qtbase, qtsvg }:
+
+libsForQt5.mkDerivation rec {
+  pname = "neovim-qt-unwrapped";
+  version = "0.2.18";
+
+  src = fetchFromGitHub {
+    owner  = "equalsraf";
+    repo   = "neovim-qt";
+    rev    = "v${version}";
+    sha256 = "sha256-BitFHHwL2aqBUpY/8eHaZIFvnDCeABC6w33Vmbx0z2g=";
+  };
+
+  cmakeFlags = [
+    "-DUSE_SYSTEM_MSGPACK=1"
+    "-DENABLE_TESTS=0"  # tests fail because xcb platform plugin is not found
+  ];
+
+  buildInputs = [
+    neovim.unwrapped # only used to generate help tags at build time
+    qtbase
+    qtsvg
+  ] ++ (with python3Packages; [
+    jinja2 python msgpack
+  ]);
+
+  nativeBuildInputs = [ cmake doxygen ];
+
+  preCheck = ''
+    # The GUI tests require a running X server, disable them
+    sed -i ../test/CMakeLists.txt -e '/^add_xtest_gui/d'
+  '';
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Neovim client library and GUI, in Qt5";
+    homepage = "https://github.com/equalsraf/neovim-qt";
+    license     = licenses.isc;
+    mainProgram = "nvim-qt";
+    maintainers = with maintainers; [ peterhoeg ];
+    inherit (neovim.meta) platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0a75821593e..b804d0502699 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35328,7 +35328,7 @@ with pkgs;
 
   neovim-gtk = callPackage ../applications/editors/neovim/neovim-gtk.nix { };
 
-  neovim-qt-unwrapped = libsForQt5.callPackage ../applications/editors/neovim/neovim-qt.nix { };
+  neovim-qt-unwrapped = callPackage ../by-name/ne/neovim-qt/package.nix { };
   neovim-qt = libsForQt5.callPackage ../applications/editors/neovim/qt.nix { };
 
   gnvim-unwrapped = callPackage ../applications/editors/neovim/gnvim { };
