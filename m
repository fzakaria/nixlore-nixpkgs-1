From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] nvc: move to pkgs/by-name
Date: Sun, 25 Aug 2024 21:13:49 +0000
Message-ID: <337340.patch.7c5948b7f99f@nixpkgs.nixlore.dev>
In-Reply-To: <337340@nixpkgs.nixlore.dev>
References: <337340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337340/commits/7c5948b7f99f1cd23e9c074976653e20baa0da45
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/nvc/default.nix       | 66 ------------------
 pkgs/by-name/nv/nvc/package.nix               | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 69 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/applications/science/electronics/nvc/default.nix
 create mode 100644 pkgs/by-name/nv/nvc/package.nix

diff --git a/pkgs/applications/science/electronics/nvc/default.nix b/pkgs/applications/science/electronics/nvc/default.nix
deleted file mode 100644
index 0ec5dcb683a5..000000000000
--- a/pkgs/applications/science/electronics/nvc/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, check
-, flex
-, pkg-config
-, which
-, elfutils
-, libffi
-, llvm
-, zlib
-, zstd
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nvc";
-  version = "1.14.1";
-
-  src = fetchFromGitHub {
-    owner = "nickg";
-    repo = "nvc";
-    rev = "r${version}";
-    hash = "sha256-EPnHm2bZCui8K/H1a6+pgec3Lrf+zAlFoKYBnLspdQQ=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    check
-    flex
-    pkg-config
-    which
-  ];
-
-  buildInputs = [
-    libffi
-    llvm
-    zlib
-    zstd
-  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
-    elfutils
-  ];
-
-  preConfigure = ''
-    mkdir build
-    cd build
-  '';
-
-  configureScript = "../configure";
-
-  configureFlags = [
-    "--enable-vhpi"
-    "--disable-lto"
-  ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "VHDL compiler and simulator";
-    mainProgram = "nvc";
-    homepage = "https://www.nickg.me.uk/nvc/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ wegank ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/nv/nvc/package.nix b/pkgs/by-name/nv/nvc/package.nix
new file mode 100644
index 000000000000..7f865f6af2f0
--- /dev/null
+++ b/pkgs/by-name/nv/nvc/package.nix
@@ -0,0 +1,69 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, check
+, flex
+, pkg-config
+, which
+, elfutils
+, libffi
+, llvm
+, zlib
+, zstd
+, apple-sdk_11
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nvc";
+  version = "1.14.1";
+
+  src = fetchFromGitHub {
+    owner = "nickg";
+    repo = "nvc";
+    rev = "r${version}";
+    hash = "sha256-EPnHm2bZCui8K/H1a6+pgec3Lrf+zAlFoKYBnLspdQQ=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    check
+    flex
+    pkg-config
+    which
+  ];
+
+  buildInputs = [
+    libffi
+    llvm
+    zlib
+    zstd
+  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
+    elfutils
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_11
+  ];
+
+  preConfigure = ''
+    mkdir build
+    cd build
+  '';
+
+  configureScript = "../configure";
+
+  configureFlags = [
+    "--enable-vhpi"
+    "--disable-lto"
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "VHDL compiler and simulator";
+    mainProgram = "nvc";
+    homepage = "https://www.nickg.me.uk/nvc/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ wegank ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df20c08d69d0..0e6b43d2b8f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18030,8 +18030,6 @@ with pkgs;
     withNgshared = false;
   };
 
-  nvc = darwin.apple_sdk_11_0.callPackage ../applications/science/electronics/nvc { };
-
   openems = callPackage ../applications/science/electronics/openems {
     qcsxcad = libsForQt5.qcsxcad;
   };
