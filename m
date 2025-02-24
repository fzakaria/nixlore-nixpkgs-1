From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Mon, 24 Feb 2025 10:21:36 +0000
Message-ID: <384728.patch.49db235ed17c@nixpkgs.nixlore.dev>
In-Reply-To: <384728@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728/commits/49db235ed17c48192dcfa61d6fe004ce245d3fd5
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xash3d-fwgs/package.nix | 102 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |   2 +
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/xa/xash3d-fwgs/package.nix

diff --git a/pkgs/by-name/xa/xash3d-fwgs/package.nix b/pkgs/by-name/xa/xash3d-fwgs/package.nix
new file mode 100644
index 000000000000..b317e9a375f6
--- /dev/null
+++ b/pkgs/by-name/xa/xash3d-fwgs/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  ensureNewerSourcesForZipFilesHook,
+  python3,
+  pkg-config,
+  wafHook,
+  SDL2,
+  libx11,
+  freetype,
+  opusfile,
+  libopus,
+  libogg,
+  libvorbis,
+  bzip2,
+  hlsdk-portable,
+  makeWrapper,
+
+  # Options
+  buildSdk ? false,
+  buildServer ? false,
+}:
+let
+  exe = if buildServer then "xash" else "xash3d";
+in
+stdenv.mkDerivation {
+  pname = "xash3d-fwgs";
+  version = "0-unstable-2026-02-25";
+
+  src = fetchFromGitHub {
+    owner = "FWGS";
+    repo = "xash3d-fwgs";
+    rev = "2c004e6cb78f0b435f2923a5105c9df43130e337";
+    hash = "sha256-Bh0JaeDO/RrMSQKvqJGbmrQoG1aR7Q+5YnBEedARliU=";
+    postCheckout = ''
+      cd $out/3rdparty
+      git submodule update --init --recursive \
+        MultiEmulator extras/xash-extras gl-wes-v2 gl4es/gl4es \
+        libbacktrace/libbacktrace library_suffix maintui mainui nanogl \
+        vgui_support
+    '';
+  };
+
+  nativeBuildInputs = [
+    ensureNewerSourcesForZipFilesHook
+    python3
+    pkg-config
+    wafHook
+    makeWrapper
+  ];
+
+  buildInputs =
+    lib.optionals (!buildServer) [
+      freetype
+      opusfile
+      libopus
+      libogg
+      libvorbis
+      bzip2
+      SDL2
+    ]
+    ++ lib.optionals (!buildServer && stdenv.isLinux) [
+      libx11
+    ];
+
+  dontAddPrefix = true;
+
+  wafConfigureFlags = [
+    "-T release"
+  ]
+  ++ lib.optionals buildServer [
+    "-d"
+  ]
+  ++ lib.optionals (!buildServer) [
+    "--sdl-use-pkgconfig"
+  ]
+  ++ lib.optionals stdenv.buildPlatform.is64bit [ "-8" ];
+
+  wafInstallFlags = [ "--destdir=${placeholder "out"}/lib" ];
+
+  postInstall = ''
+    mkdir -p $out/bin
+    mv $out/lib/${exe} $out/bin/${exe}-unwrapped
+    makeWrapper $out/bin/${exe}-unwrapped $out/bin/${exe} \
+      --set XASH3D_RODIR $out/lib/valve \
+      --run "export XASH3D_BASEDIR=\$HOME/.xash3d/" \
+      --prefix ${
+        if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH"
+      } : "$out/lib"
+  ''
+  + lib.optionalString buildSdk "cp -TR ${hlsdk-portable}/valve $out/lib/valve";
+
+  meta = {
+    homepage = "https://github.com/FWGS/xash3d-fwgs";
+    description = "Xash3D FWGS engine";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ r4v3n6101 ];
+    mainProgram = exe;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 788e8b7fd30f..526c653f2bf1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11445,6 +11445,8 @@ with pkgs;
     xonotic
     ;
 
+  xash-dedicated = callPackage ../by-name/xa/xash3d-fwgs/package.nix { buildServer = true; };
+
   xonotic-glx =
     (callPackage ../games/xonotic {
       withSDL = false;
