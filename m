From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ueberzugpp: move to pkgs/by-name
Date: Sat, 24 Feb 2024 22:50:45 +0000
Message-ID: <291254.patch.be840e52ede3@nixpkgs.nixlore.dev>
In-Reply-To: <291254@nixpkgs.nixlore.dev>
References: <291254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291254/commits/be840e52ede33d07d3de8d62405ddf4023c1195b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/ueberzugpp/package.nix     | 96 ++++++++++++++++++++++
 pkgs/tools/graphics/ueberzugpp/default.nix | 96 ----------------------
 pkgs/top-level/all-packages.nix            |  4 +-
 3 files changed, 99 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/ue/ueberzugpp/package.nix
 delete mode 100644 pkgs/tools/graphics/ueberzugpp/default.nix

diff --git a/pkgs/by-name/ue/ueberzugpp/package.nix b/pkgs/by-name/ue/ueberzugpp/package.nix
new file mode 100644
index 000000000000..af9d00b861c3
--- /dev/null
+++ b/pkgs/by-name/ue/ueberzugpp/package.nix
@@ -0,0 +1,96 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, openssl
+, zeromq
+, cppzmq
+, tbb_2021_8
+, spdlog
+, libsodium
+, fmt
+, vips
+, nlohmann_json
+, libsixel
+, microsoft-gsl
+, chafa
+, cli11
+, libexif
+, range-v3
+, enableOpencv ? stdenv.isLinux
+, opencv
+, enableWayland ? stdenv.isLinux
+, extra-cmake-modules
+, wayland
+, wayland-protocols
+, enableX11 ? stdenv.isLinux
+, xorg
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ueberzugpp";
+  version = "2.9.3";
+
+  src = fetchFromGitHub {
+    owner = "jstkdng";
+    repo = "ueberzugpp";
+    rev = "v${version}";
+    hash = "sha256-jNiDQy9el9fUK03Dt55wPb4LFB1iDiytUxg8zM4Bj6E=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    zeromq
+    cppzmq
+    tbb_2021_8
+    spdlog
+    libsodium
+    fmt
+    vips
+    nlohmann_json
+    libsixel
+    microsoft-gsl
+    chafa
+    cli11
+    libexif
+    range-v3
+  ] ++ lib.optionals enableOpencv [
+    opencv
+  ] ++ lib.optionals enableWayland [
+    extra-cmake-modules
+    wayland
+    wayland-protocols
+  ] ++ lib.optionals enableX11 [
+    xorg.libX11
+    xorg.xcbutilimage
+  ];
+
+  cmakeFlags = lib.optionals (!enableOpencv) [
+    "-DENABLE_OPENCV=OFF"
+  ] ++ lib.optionals enableWayland [
+    "-DENABLE_WAYLAND=ON"
+  ] ++ lib.optionals (!enableX11) [
+    "-DENABLE_X11=OFF"
+  ];
+
+  # error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.14 or newer
+  preBuild = lib.optionalString (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11.0") ''
+    export MACOSX_DEPLOYMENT_TARGET=10.14
+  '';
+
+  meta = with lib; {
+    description = "Drop in replacement for ueberzug written in C++";
+    homepage = "https://github.com/jstkdng/ueberzugpp";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ aleksana wegank ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/graphics/ueberzugpp/default.nix b/pkgs/tools/graphics/ueberzugpp/default.nix
deleted file mode 100644
index af9d00b861c3..000000000000
--- a/pkgs/tools/graphics/ueberzugpp/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, openssl
-, zeromq
-, cppzmq
-, tbb_2021_8
-, spdlog
-, libsodium
-, fmt
-, vips
-, nlohmann_json
-, libsixel
-, microsoft-gsl
-, chafa
-, cli11
-, libexif
-, range-v3
-, enableOpencv ? stdenv.isLinux
-, opencv
-, enableWayland ? stdenv.isLinux
-, extra-cmake-modules
-, wayland
-, wayland-protocols
-, enableX11 ? stdenv.isLinux
-, xorg
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ueberzugpp";
-  version = "2.9.3";
-
-  src = fetchFromGitHub {
-    owner = "jstkdng";
-    repo = "ueberzugpp";
-    rev = "v${version}";
-    hash = "sha256-jNiDQy9el9fUK03Dt55wPb4LFB1iDiytUxg8zM4Bj6E=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-    zeromq
-    cppzmq
-    tbb_2021_8
-    spdlog
-    libsodium
-    fmt
-    vips
-    nlohmann_json
-    libsixel
-    microsoft-gsl
-    chafa
-    cli11
-    libexif
-    range-v3
-  ] ++ lib.optionals enableOpencv [
-    opencv
-  ] ++ lib.optionals enableWayland [
-    extra-cmake-modules
-    wayland
-    wayland-protocols
-  ] ++ lib.optionals enableX11 [
-    xorg.libX11
-    xorg.xcbutilimage
-  ];
-
-  cmakeFlags = lib.optionals (!enableOpencv) [
-    "-DENABLE_OPENCV=OFF"
-  ] ++ lib.optionals enableWayland [
-    "-DENABLE_WAYLAND=ON"
-  ] ++ lib.optionals (!enableX11) [
-    "-DENABLE_X11=OFF"
-  ];
-
-  # error: aligned deallocation function of type 'void (void *, std::align_val_t) noexcept' is only available on macOS 10.14 or newer
-  preBuild = lib.optionalString (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11.0") ''
-    export MACOSX_DEPLOYMENT_TARGET=10.14
-  '';
-
-  meta = with lib; {
-    description = "Drop in replacement for ueberzug written in C++";
-    homepage = "https://github.com/jstkdng/ueberzugpp";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ aleksana wegank ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afd7b9b2eb4b..d7f3a96113ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35777,7 +35777,9 @@ with pkgs;
 
   ueberzug = with python3Packages; toPythonApplication ueberzug;
 
-  ueberzugpp = darwin.apple_sdk_11_0.callPackage ../tools/graphics/ueberzugpp { };
+  ueberzugpp = callPackage ../by-name/ue/ueberzugpp/package.nix {
+    stdenv = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;
+  };
 
   uefi-run = callPackage ../tools/virtualization/uefi-run { };
 
