From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-im-emoji-picker: init at 1.1.0
Date: Thu, 29 Aug 2024 13:05:48 +0000
Message-ID: <338176.patch.0ddbe1da4eaa@nixpkgs.nixlore.dev>
In-Reply-To: <338176@nixpkgs.nixlore.dev>
References: <338176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338176/commits/0ddbe1da4eaa0bc605d315bc58efcfd7d446aa96
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/default.nix    |  4 ++
 .../fcitx5/fcitx5-im-emoji-picker.nix         | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 60 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-im-emoji-picker.nix

diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
index 6c0c53f479db..d68edafdce6d 100644
--- a/pkgs/tools/inputmethods/fcitx5/default.nix
+++ b/pkgs/tools/inputmethods/fcitx5/default.nix
@@ -33,6 +33,8 @@
 , xcb-imdkit
 , libxkbfile
 , nixosTests
+, qtwayland
+, wrapQtAppsHook
 }:
 let
   enDictVer = "20121020";
@@ -60,6 +62,7 @@ stdenv.mkDerivation rec {
     cmake
     extra-cmake-modules
     pkg-config
+    wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -90,6 +93,7 @@ stdenv.mkDerivation rec {
     xcb-imdkit
     xkeyboard_config
     libxkbfile
+    qtwayland
   ];
 
   passthru = {
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-im-emoji-picker.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-im-emoji-picker.nix
new file mode 100644
index 000000000000..2441161808f7
--- /dev/null
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-im-emoji-picker.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  fcitx5,
+  pkg-config,
+  qtbase,
+  wrapQtAppsHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fcitx5-im-emoji-picker";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "GaZaTu";
+    repo = "im-emoji-picker";
+    rev = "v${version}";
+    hash = "sha256-ha0okJz/WEdhrNTZr5ZdbqBypS0gEnPpu7zrPfQGl78=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    fcitx5
+    qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "ONLY_FCITX5" true)
+  ];
+
+  preConfigure = ''
+    # Remove hardcoded install prefix
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "set(CMAKE_INSTALL_PREFIX /usr)" ""
+  '';
+
+  meta = with lib; {
+    description = "Emoji picker compatible with Linux systems using either XServer or Wayland";
+    homepage = "https://github.com/GaZaTu/im-emoji-picker";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nickhu ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d7124449ad84..d83573a855e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7652,7 +7652,7 @@ with pkgs;
 
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
-  fcitx5 = callPackage ../tools/inputmethods/fcitx5 { };
+  fcitx5 = libsForQt5.callPackage ../tools/inputmethods/fcitx5 { };
 
   fcitx5-bamboo = callPackage ../tools/inputmethods/fcitx5/fcitx5-bamboo.nix { };
 
@@ -7678,6 +7678,8 @@ with pkgs;
 
   fcitx5-hangul = callPackage ../tools/inputmethods/fcitx5/fcitx5-hangul.nix { };
 
+  fcitx5-im-emoji-picker = libsForQt5.callPackage ../tools/inputmethods/fcitx5/fcitx5-im-emoji-picker.nix { };
+
   fcitx5-rime = callPackage ../tools/inputmethods/fcitx5/fcitx5-rime.nix { };
 
   fcitx5-table-extra = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-extra.nix { };
