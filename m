From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] taterclient-ddnet: init at 8.6.0
Date: Thu, 03 Oct 2024 16:26:53 +0000
Message-ID: <346206.patch.d455bca0cd83@nixpkgs.nixlore.dev>
In-Reply-To: <346206@nixpkgs.nixlore.dev>
References: <346206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346206/commits/d455bca0cd8321a619d0c3a3bb2b9ef3484d1921
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taterclient-ddnet/package.nix | 136 ++++++++++++++++++
 pkgs/games/ddnet/default.nix                  |   5 +
 2 files changed, 141 insertions(+)
 create mode 100644 pkgs/by-name/ta/taterclient-ddnet/package.nix

diff --git a/pkgs/by-name/ta/taterclient-ddnet/package.nix b/pkgs/by-name/ta/taterclient-ddnet/package.nix
new file mode 100644
index 000000000000..95799e7b64fb
--- /dev/null
+++ b/pkgs/by-name/ta/taterclient-ddnet/package.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cargo,
+  cmake,
+  ninja,
+  pkg-config,
+  rustPlatform,
+  rustc,
+  curl,
+  freetype,
+  libGLU,
+  libnotify,
+  libogg,
+  libX11,
+  opusfile,
+  pcre,
+  python3,
+  SDL2,
+  sqlite,
+  wavpack,
+  ffmpeg,
+  x264,
+  vulkan-headers,
+  vulkan-loader,
+  glslang,
+  spirv-tools,
+  gtest,
+  darwin,
+}:
+let
+  clientExecutable = "TaterClient-DDNet";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "taterclient-ddnet";
+  version = "8.6.0";
+
+  src = fetchFromGitHub {
+    owner = "sjrc6";
+    repo = "taterclient-ddnet";
+    rev = finalAttrs.version;
+    hash = "sha256-IfTQRMC2wcEH+KhlADHVIhfavlTN4mfTtlN5+/KojA0=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit (finalAttrs) pname src version;
+    hash = "sha256-L6NsLC5hg4/MlTfnOITBNoPIoKxlDx5BwXWnV7W4uT0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    rustc
+    cargo
+    rustPlatform.cargoSetupHook
+  ];
+
+  nativeCheckInputs = [ gtest ];
+
+  buildInputs =
+    [
+      curl
+      libnotify
+      pcre
+      python3
+      sqlite
+      freetype
+      libGLU
+      libogg
+      opusfile
+      SDL2
+      wavpack
+      ffmpeg
+      x264
+      vulkan-loader
+      vulkan-headers
+      glslang
+      spirv-tools
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ libX11 ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        Carbon
+        Cocoa
+        OpenGL
+        Security
+      ]
+    );
+
+  postPatch = ''
+    substituteInPlace src/engine/shared/storage.cpp \
+      --replace-fail /usr/ $out/
+  '';
+
+  cmakeFlags = [
+    "-DAUTOUPDATE=OFF"
+    "-DCLIENT=ON"
+    "-DSERVER=OFF"
+    "-DTOOLS=OFF"
+    "-DCLIENT_EXECUTABLE=${clientExecutable}"
+  ];
+
+  # Tests loop forever on Darwin for some reason
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  checkTarget = "run_tests";
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Upstream links against <prefix>/lib while it installs this library in <prefix>/lib/ddnet
+    install_name_tool -change "$out/lib/libsteam_api.dylib" "$out/lib/ddnet/libsteam_api.dylib" "$out/bin/${clientExecutable}"
+  '';
+
+  postInstall = ''
+    # Desktop application conflicts with the ddnet package
+    mv "$out/share/applications/ddnet.desktop" "$out/share/applications/taterclient-ddnet.desktop"
+
+    substituteInPlace $out/share/applications/taterclient-ddnet.desktop \
+      --replace-fail "Exec=DDNet" "Exec=${clientExecutable}" \
+      --replace-fail "Name=DDNet" "Name=TaterClient (DDNet)" \
+      --replace-fail "Comment=Launch DDNet" "Comment=Launch ${clientExecutable}"
+  '';
+
+  meta = {
+    description = "Modification of DDNet teeworlds client";
+    homepage = "https://github.com/sjrc6/taterclient-ddnet";
+    changelog = "https://github.com/sjrc6/taterclient-ddnet/releases";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      melon
+      theobori
+    ];
+    mainProgram = clientExecutable;
+  };
+})
diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index baeabd63ebe4..6cd0c0c2f88b 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -122,6 +122,11 @@ stdenv.mkDerivation rec {
     rm -rf $out/share/metainfo
   '';
 
+  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Upstream links against <prefix>/lib while it installs this library in <prefix>/lib/ddnet
+    install_name_tool -change "$out/lib/libsteam_api.dylib" "$out/lib/ddnet/libsteam_api.dylib" "$out/bin/DDNet"
+  '';
+
   meta = with lib; {
     description = "Teeworlds modification with a unique cooperative gameplay";
     longDescription = ''
