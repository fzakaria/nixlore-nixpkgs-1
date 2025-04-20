From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dfilemanager: move to by-name
Date: Sun, 20 Apr 2025 03:05:42 +0000
Message-ID: <400240.patch.5c5f656c97d7@nixpkgs.nixlore.dev>
In-Reply-To: <400240@nixpkgs.nixlore.dev>
References: <400240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400240/commits/5c5f656c97d7d4e50cc933c7ad15fafbb7a75972
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/dfilemanager/default.nix    | 40 ------------------
 pkgs/by-name/df/dfilemanager/package.nix      | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 42 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/file-managers/dfilemanager/default.nix
 create mode 100644 pkgs/by-name/df/dfilemanager/package.nix

diff --git a/pkgs/applications/file-managers/dfilemanager/default.nix b/pkgs/applications/file-managers/dfilemanager/default.nix
deleted file mode 100644
index 44f2675f18d6..000000000000
--- a/pkgs/applications/file-managers/dfilemanager/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  cmake,
-  file,
-  qtbase,
-  qttools,
-  solid,
-}:
-
-mkDerivation {
-  pname = "dfilemanager";
-  version = "unstable-2021-02-20";
-
-  src = fetchFromGitHub {
-    owner = "probonopd";
-    repo = "dfilemanager";
-    rev = "61179500a92575e05cf9a71d401c388726bfd73d";
-    sha256 = "sha256-BHd2dZDVxy82vR6PyXIS5M6zBGJ4bQfOhdBCdOww4kc=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    qtbase
-    qttools
-    file
-    solid
-  ];
-
-  cmakeFlags = [ "-DQT5BUILD=true" ];
-
-  meta = {
-    homepage = "https://github.com/probonopd/dfilemanager";
-    description = "File manager written in Qt/C++";
-    mainProgram = "dfm";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/df/dfilemanager/package.nix b/pkgs/by-name/df/dfilemanager/package.nix
new file mode 100644
index 000000000000..74d65f0ecc16
--- /dev/null
+++ b/pkgs/by-name/df/dfilemanager/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libsForQt5,
+  file,
+}:
+
+stdenv.mkDerivation {
+  pname = "dfilemanager";
+  version = "unstable-2021-02-20";
+
+  src = fetchFromGitHub {
+    owner = "probonopd";
+    repo = "dfilemanager";
+    rev = "61179500a92575e05cf9a71d401c388726bfd73d";
+    hash = "sha256-BHd2dZDVxy82vR6PyXIS5M6zBGJ4bQfOhdBCdOww4kc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qttools
+    libsForQt5.solid
+    file
+  ];
+
+  cmakeFlags = [ "-DQT5BUILD=true" ];
+
+  meta = {
+    homepage = "https://github.com/probonopd/dfilemanager";
+    description = "File manager written in Qt/C++";
+    mainProgram = "dfm";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 548a6291147d..cda54c7bcf27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13982,8 +13982,6 @@ with pkgs;
 
   dfasma = libsForQt5.callPackage ../applications/audio/dfasma { };
 
-  dfilemanager = libsForQt5.callPackage ../applications/file-managers/dfilemanager { };
-
   direwolf = callPackage ../applications/radio/direwolf {
     hamlib = hamlib_4;
   };
