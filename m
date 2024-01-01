From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wivrn: init at 0.10.1
Date: Mon, 01 Jan 2024 19:49:17 +0000
Message-ID: <278126.patch.19e0a58bcc6f@nixpkgs.nixlore.dev>
In-Reply-To: <278126@nixpkgs.nixlore.dev>
References: <278126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278126/commits/19e0a58bcc6f1df16c48cdbac7d159d0e6fd9a00
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wivrn/package.nix | 123 ++++++++++++++++++++++++++++++
 1 file changed, 123 insertions(+)
 create mode 100644 pkgs/by-name/wi/wivrn/package.nix

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
new file mode 100644
index 000000000000..5463555e3855
--- /dev/null
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -0,0 +1,123 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, vulkan-headers
+, vulkan-loader
+, x264
+, xorg
+, eigen
+, boost
+, glm
+, spdlog
+, monado
+, openxr-loader
+, nlohmann_json
+, harfbuzz
+, freetype
+, glslang
+, python3
+, udev
+, ffmpeg
+, libva
+, libdrm
+, avahi
+, libpulseaudio
+, pkgs
+}:
+let
+  # We need tiny_gltf.h and draco doesn't provide it
+  tinygltf = pkgs.callPackage "${pkgs.path}/pkgs/development/libraries/draco/tinygltf.nix" {};
+
+  # The commit of monado specified in CMakeLists.txt
+  vendorMonado = monado.overrideAttrs rec {
+    postInstall = ''
+      mv src/xrt/compositor/libcomp_main.a $out/lib/libcomp_main.a
+    '';
+    version = "79bf8eb8fa168f65f4e5505e0525ee74aa88783e";
+    src = pkgs.fetchgit {
+      url = "https://gitlab.freedesktop.org/monado/monado.git";
+      rev = version;
+      hash = "sha256-lzvu8xw/10pMP4pWzEDYKKoBL6GbzsmbeOCqLsuN2lk=";
+    };
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "wivrn";
+  version = "0.10.1";
+
+  CPM_LOCAL_PACKAGES_ONLY = "ON";
+
+  src = fetchFromGitHub {
+    owner = "Meumeu";
+    repo = "WiVRn";
+#    rev = version;
+#    hash = "sha256-3+ljuRLrhs0j6AYjGcfPKNR7byk6qnFk3COLefNu85A=";
+    rev = "v${version}";
+    hash = "sha256-e9wcy9t2SdumQ+8I1pPUVuPOwnD+CK3NUZvOAAUXs4w=";
+  };
+
+  buildInputs = [
+    vulkan-headers
+    vulkan-loader
+    x264
+    eigen
+    boost
+    glm
+    spdlog
+    vendorMonado
+    tinygltf
+    xorg.libX11
+    xorg.libXrandr
+    openxr-loader
+    nlohmann_json
+    harfbuzz
+    freetype
+    glslang
+    udev
+    ffmpeg
+    libva
+    libdrm
+    avahi
+    libpulseaudio
+  ];
+
+  patchPhase = ''
+    substituteInPlace CMakeLists.txt \
+      --replace 'FetchContent_Declare(boostpfr      URL https://github.com/boostorg/pfr/archive/refs/tags/2.0.3.tar.gz)' "find_package(Boost COMPONENTS headers)"
+
+    substituteInPlace server/CMakeLists.txt \
+      --replace 'Boost::pfr' 'Boost::headers'
+
+    substituteInPlace common/CMakeLists.txt \
+      --replace 'FetchContent_MakeAvailable(boostpfr)' "find_package(Boost COMPONENTS headers)" \
+      --replace 'target_link_libraries(wivrn-common PUBLIC Boost::pfr)' 'target_link_libraries(wivrn-common PUBLIC Boost::headers)'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    python3
+  ];
+
+  cmakeFlags = [
+    "-DUSE_SYSTEM_FREETYPE=1"
+    "-DFETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS"
+    "-DFETCHCONTENT_SOURCE_DIR_MONADO=${vendorMonado.src}"
+    "-DFETCHCONTENT_FULLY_DISCONNECTED=1"
+  ];
+
+  postFixup = ''
+    substituteInPlace $out/share/openxr/1/openxr_wivrn.json --replace "../../../" ""
+  '';
+
+  meta = with lib; {
+    description = "An OpenXR streaming application to a standalone headset";
+    homepage = "https://github.com/Meumeu/WiVRn/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ matthewcroughan ];
+    mainProgram = "wivrn-server";
+    platforms = platforms.all;
+  };
+}
