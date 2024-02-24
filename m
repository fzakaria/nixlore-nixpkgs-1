From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpt4all: rename `gpt4all-chat` in `gpt4all`
Date: Sat, 24 Feb 2024 12:39:48 +0000
Message-ID: <291132.patch.3cdf5be0dcdc@nixpkgs.nixlore.dev>
In-Reply-To: <291132@nixpkgs.nixlore.dev>
References: <291132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291132/commits/3cdf5be0dcdc7c829de77c6e7dd519e3d72f591f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpt4all-chat/package.nix | 72 -----------------------
 pkgs/by-name/gp/gpt4all/package.nix      | 73 ++++++++++++++++++++++++
 pkgs/top-level/aliases.nix               |  3 +
 3 files changed, 76 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/by-name/gp/gpt4all-chat/package.nix
 create mode 100644 pkgs/by-name/gp/gpt4all/package.nix

diff --git a/pkgs/by-name/gp/gpt4all-chat/package.nix b/pkgs/by-name/gp/gpt4all-chat/package.nix
deleted file mode 100644
index 8337ad938391..000000000000
--- a/pkgs/by-name/gp/gpt4all-chat/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, qt6
-, fmt
-, shaderc
-, vulkan-headers
-, wayland
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gpt4all-chat";
-  version = "2.7.1";
-
-  src = fetchFromGitHub {
-    fetchSubmodules = true;
-    hash = "sha256-PXOnhSU8YaV0fcLAptSVjsUP2Za23GFUxyOkL0T6z0o=";
-    owner = "nomic-ai";
-    repo = "gpt4all";
-    rev = "v${finalAttrs.version}";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/gpt4all-chat";
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace 'set(CMAKE_INSTALL_PREFIX ''${CMAKE_BINARY_DIR}/install)' ""
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    fmt
-    qt6.qtwayland
-    qt6.qtquicktimeline
-    qt6.qtsvg
-    qt6.qthttpserver
-    qt6.qtwebengine
-    qt6.qt5compat
-    shaderc
-    vulkan-headers
-    wayland
-  ];
-
-  cmakeFlags = [
-    "-DKOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER=OFF"
-    "-DKOMPUTE_OPT_DISABLE_VULKAN_VERSION_CHECK=ON"
-    "-DKOMPUTE_OPT_USE_BUILT_IN_FMT=OFF"
-  ];
-
-  postInstall = ''
-    rm -rf $out/include
-    rm -rf $out/lib/*.a
-    mv $out/bin/chat $out/bin/${finalAttrs.meta.mainProgram}
-    install -m 444 -D $src/gpt4all-chat/flatpak-manifest/io.gpt4all.gpt4all.desktop $out/share/applications/io.gpt4all.gpt4all.desktop
-    install -m 444 -D $src/gpt4all-chat/icons/logo.svg $out/share/icons/hicolor/scalable/apps/io.gpt4all.gpt4all.svg
-    substituteInPlace $out/share/applications/io.gpt4all.gpt4all.desktop \
-      --replace 'Exec=chat' 'Exec=${finalAttrs.meta.mainProgram}'
-  '';
-
-  meta = {
-    description = "A free-to-use, locally running, privacy-aware chatbot. No GPU or internet required";
-    homepage = "https://github.com/nomic-ai/gpt4all-chat";
-    license = lib.licenses.mit;
-    mainProgram = "gpt4all-chat";
-    maintainers = with lib.maintainers; [ drupol polygon ];
-  };
-})
diff --git a/pkgs/by-name/gp/gpt4all/package.nix b/pkgs/by-name/gp/gpt4all/package.nix
new file mode 100644
index 000000000000..e6119fc9212e
--- /dev/null
+++ b/pkgs/by-name/gp/gpt4all/package.nix
@@ -0,0 +1,73 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, qt6
+, fmt
+, shaderc
+, vulkan-headers
+, wayland
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gpt4all";
+  version = "2.7.1";
+
+  src = fetchFromGitHub {
+    fetchSubmodules = true;
+    hash = "sha256-PXOnhSU8YaV0fcLAptSVjsUP2Za23GFUxyOkL0T6z0o=";
+    owner = "nomic-ai";
+    repo = "gpt4all";
+    rev = "v${finalAttrs.version}";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/gpt4all-chat";
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace 'set(CMAKE_INSTALL_PREFIX ''${CMAKE_BINARY_DIR}/install)' ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    fmt
+    qt6.qtwayland
+    qt6.qtquicktimeline
+    qt6.qtsvg
+    qt6.qthttpserver
+    qt6.qtwebengine
+    qt6.qt5compat
+    shaderc
+    vulkan-headers
+    wayland
+  ];
+
+  cmakeFlags = [
+    "-DKOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER=OFF"
+    "-DKOMPUTE_OPT_DISABLE_VULKAN_VERSION_CHECK=ON"
+    "-DKOMPUTE_OPT_USE_BUILT_IN_FMT=OFF"
+  ];
+
+  postInstall = ''
+    rm -rf $out/include
+    rm -rf $out/lib/*.a
+    mv $out/bin/chat $out/bin/${finalAttrs.meta.mainProgram}
+    install -m 444 -D $src/gpt4all-chat/flatpak-manifest/io.gpt4all.gpt4all.desktop $out/share/applications/io.gpt4all.gpt4all.desktop
+    install -m 444 -D $src/gpt4all-chat/icons/logo.svg $out/share/icons/hicolor/scalable/apps/io.gpt4all.gpt4all.svg
+    substituteInPlace $out/share/applications/io.gpt4all.gpt4all.desktop \
+      --replace 'Exec=chat' 'Exec=${finalAttrs.meta.mainProgram}'
+  '';
+
+  meta = {
+    changelog = "https://github.com/nomic-ai/gpt4all/releases/tag/v${finalAttrs.version}";
+    description = "A free-to-use, locally running, privacy-aware chatbot. No GPU or internet required";
+    homepage = "https://github.com/nomic-ai/gpt4all";
+    license = lib.licenses.mit;
+    mainProgram = "gpt4all";
+    maintainers = with lib.maintainers; [ drupol polygon ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5d0ef64bf9a6..6398109f67de 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -411,6 +411,9 @@ mapAliases ({
   govendor = throw "'govendor' has been removed as it is no longer maintained upstream, please use Go modules instead"; # Added 2023-12-26
   gometer = throw "gometer has been removed from nixpkgs because goLance stopped offering Linux support"; # Added 2023-02-10
   gprbuild-boot = gnatPackages.gprbuild-boot; # Added 2024-02-25;
+
+  gpt4all-chat = throw "gpt4all-chat has been renamed to gpt4all"; # Added 2024-02-27
+
   graalvm11-ce = throw "graalvm11-ce has been removed because upstream dropped support to different JDK versions for each GraalVM release. Please use graalvm-ce instead"; # Added 2023-09-26
   graalvm17-ce = throw "graalvm17-ce has been removed because upstream dropped support to different JDK versions for each GraalVM release. Please use graalvm-ce instead"; # Added 2023-09-26
   graalvm19-ce = throw "graalvm19-ce has been removed because upstream dropped support to different JDK versions for each GraalVM release. Please use graalvm-ce instead"; # Added 2023-09-26
