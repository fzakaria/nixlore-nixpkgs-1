From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linyaps: init at 1.8.0
Date: Sun, 18 May 2025 04:38:06 +0000
Message-ID: <408244.patch.04233ad4cc26@nixpkgs.nixlore.dev>
In-Reply-To: <408244@nixpkgs.nixlore.dev>
References: <408244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408244/commits/04233ad4cc266d6880443d680cb36e91bebeb334
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linyaps/package.nix | 90 +++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/li/linyaps/package.nix

diff --git a/pkgs/by-name/li/linyaps/package.nix b/pkgs/by-name/li/linyaps/package.nix
new file mode 100644
index 000000000000..4f55f02c2805
--- /dev/null
+++ b/pkgs/by-name/li/linyaps/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  autoPatchelfHook,
+  qt5,
+  libcap,
+  nlohmann_json,
+  cli11,
+  gtest,
+  tl-expected,
+  yaml-cpp,
+  libelf,
+  ostree,
+  libsysprof-capture,
+  xz,
+  curl,
+  libseccomp,
+  gpgme,
+  libsodium,
+  util-linux,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linyaps";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenAtom-Linyaps";
+    repo = "linyaps";
+    tag = finalAttrs.version;
+    hash = "sha256-grQ+iJBLEtwvfSFipZlbWl4ZhIrPXzDZjOSaqKfAzqI=";
+  };
+
+  postPatch = ''
+    substituteInPlace misc/CMakeLists.txt \
+      --replace-fail "/etc/" ''\'''${CMAKE_INSTALL_PREFIX}/etc/'
+    substituteInPlace misc/share/applications/linyaps.desktop \
+      --replace-fail "/usr/bin/" ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    autoPatchelfHook
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    tl-expected
+    yaml-cpp
+    nlohmann_json
+    cli11
+    gtest
+    libelf
+    ostree
+    libsysprof-capture
+    xz
+    curl
+    libcap
+    libseccomp
+    gpgme
+    libsodium
+    util-linux
+    qt5.qtbase
+    (lib.getLib stdenv.cc.cc)
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "None")
+    (lib.cmakeBool "CPM_LOCAL_PACKAGES_ONLY" false)
+    "-Wno-dev"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Next-Gen Universal Package Manager";
+    homepage = "https://github.com/OpenAtom-Linyaps/linyaps";
+    mainProgram = "ll-cli";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+})
