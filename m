From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] projectm-sdl-cpp: init at 0-unstable-2024-08-07
Date: Sun, 10 Nov 2024 20:51:53 +0000
Message-ID: <355064.patch.1e1d443149d2@nixpkgs.nixlore.dev>
In-Reply-To: <355064@nixpkgs.nixlore.dev>
References: <355064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355064/commits/1e1d443149d22a4b7215ff48d346430e8297bab4
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projectm-sdl-cpp/package.nix | 64 ++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/pr/projectm-sdl-cpp/package.nix

diff --git a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
new file mode 100644
index 000000000000..8ef432e17b37
--- /dev/null
+++ b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libprojectm,
+  poco,
+  utf8proc,
+  SDL2,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "projectm-sdl-cpp";
+  version = "0-unstable-2024-08-07";
+
+  src = fetchFromGitHub {
+    owner = "projectM-visualizer";
+    repo = "frontend-sdl-cpp";
+    rev = "df6bfb51d7be335b4c258e2085f13d14e27f14a9";
+    hash = "sha256-WcQMwI0i7hON31FpgBSSUoqqlENj6SUwKTXfl7i6jn4=";
+    fetchSubmodules = true;
+  };
+
+  # Probably an artifact of the vcpkg package
+  postPatch = ''
+    substituteInPlace ImGui.cmake \
+      --replace-fail "SDL2::SDL2main" ""
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail "SDL2::SDL2main" ""
+  '';
+
+  cmakeFlags = [
+    # Doesn't seem to be present in the source tree, so the installation fails if enabled
+    (lib.cmakeBool "ENABLE_DESKTOP_ICON" false)
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    libprojectm
+    poco
+    utf8proc
+    SDL2
+  ];
+
+  # poco 1.14 requires c++17
+  NIX_CFLAGS_COMPILE = [ "-std=gnu++17" ];
+
+  strictDeps = true;
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Standalone application based on libprojectM and libSDL that turns your desktop audio into awesome visuals";
+    homepage = "https://github.com/projectM-visualizer/frontend-sdl-cpp";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fgaz ];
+    mainProgram = "projectMSDL";
+    platforms = lib.platforms.all;
+  };
+}
