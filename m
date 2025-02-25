From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ddnet: move to by-name
Date: Tue, 25 Feb 2025 14:13:33 +0000
Message-ID: <385026.patch.65bcebfa19ab@nixpkgs.nixlore.dev>
In-Reply-To: <385026@nixpkgs.nixlore.dev>
References: <385026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385026/commits/65bcebfa19ab37438768f99a111c15c4cda7dbab
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/dd/ddnet/package.nix | 138 ++++++++++++++++++++++++++++++
 pkgs/games/ddnet/default.nix      | 138 ------------------------------
 pkgs/top-level/all-packages.nix   |   1 -
 3 files changed, 138 insertions(+), 139 deletions(-)
 create mode 100644 pkgs/by-name/dd/ddnet/package.nix
 delete mode 100644 pkgs/games/ddnet/default.nix

diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
new file mode 100644
index 000000000000..444991064d42
--- /dev/null
+++ b/pkgs/by-name/dd/ddnet/package.nix
@@ -0,0 +1,138 @@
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
+  buildClient ? true,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ddnet";
+  version = "19.0";
+
+  src = fetchFromGitHub {
+    owner = "ddnet";
+    repo = pname;
+    rev = version;
+    hash = "sha256-R9LXcYM96fibHzpXDWIOSASKIbh+GeiGyz7xVvV2v1Q=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    name = "${pname}-${version}";
+    inherit src;
+    hash = "sha256-VKGc4LQjt2FHbELLBKtV8rKpxjGBrzlA3m9BSdZ/6Z0=";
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
+  nativeCheckInputs = [
+    gtest
+  ];
+
+  buildInputs =
+    [
+      curl
+      libnotify
+      pcre
+      python3
+      sqlite
+    ]
+    ++ lib.optionals buildClient (
+      [
+        freetype
+        libGLU
+        libogg
+        opusfile
+        SDL2
+        wavpack
+        ffmpeg
+        x264
+        vulkan-loader
+        vulkan-headers
+        glslang
+        spirv-tools
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        libX11
+      ]
+    );
+
+  postPatch = ''
+    substituteInPlace src/engine/shared/storage.cpp \
+      --replace /usr/ $out/
+  '';
+
+  cmakeFlags = [
+    "-DAUTOUPDATE=OFF"
+    "-DCLIENT=${if buildClient then "ON" else "OFF"}"
+  ];
+
+  # Tests loop forever on Darwin for some reason
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  checkTarget = "run_tests";
+
+  postInstall = lib.optionalString (!buildClient) ''
+    # DDNet's CMakeLists.txt automatically installs .desktop
+    # shortcuts and icons for the client, even if the client
+    # is not supposed to be built
+    rm -rf $out/share/applications
+    rm -rf $out/share/icons
+    rm -rf $out/share/metainfo
+  '';
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Upstream links against <prefix>/lib while it installs this library in <prefix>/lib/ddnet
+    install_name_tool -change "$out/lib/libsteam_api.dylib" "$out/lib/ddnet/libsteam_api.dylib" "$out/bin/DDNet"
+  '';
+
+  meta = with lib; {
+    description = "Teeworlds modification with a unique cooperative gameplay";
+    longDescription = ''
+      DDraceNetwork (DDNet) is an actively maintained version of DDRace,
+      a Teeworlds modification with a unique cooperative gameplay.
+      Help each other play through custom maps with up to 64 players,
+      compete against the best in international tournaments,
+      design your own maps, or run your own server.
+    '';
+    homepage = "https://ddnet.org";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      lom
+      ncfavier
+      Scrumplex
+      sirseruju
+    ];
+    mainProgram = "DDNet";
+  };
+}
diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
deleted file mode 100644
index 444991064d42..000000000000
--- a/pkgs/games/ddnet/default.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cargo,
-  cmake,
-  ninja,
-  pkg-config,
-  rustPlatform,
-  rustc,
-  curl,
-  freetype,
-  libGLU,
-  libnotify,
-  libogg,
-  libX11,
-  opusfile,
-  pcre,
-  python3,
-  SDL2,
-  sqlite,
-  wavpack,
-  ffmpeg,
-  x264,
-  vulkan-headers,
-  vulkan-loader,
-  glslang,
-  spirv-tools,
-  gtest,
-  buildClient ? true,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ddnet";
-  version = "19.0";
-
-  src = fetchFromGitHub {
-    owner = "ddnet";
-    repo = pname;
-    rev = version;
-    hash = "sha256-R9LXcYM96fibHzpXDWIOSASKIbh+GeiGyz7xVvV2v1Q=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    name = "${pname}-${version}";
-    inherit src;
-    hash = "sha256-VKGc4LQjt2FHbELLBKtV8rKpxjGBrzlA3m9BSdZ/6Z0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    rustc
-    cargo
-    rustPlatform.cargoSetupHook
-  ];
-
-  nativeCheckInputs = [
-    gtest
-  ];
-
-  buildInputs =
-    [
-      curl
-      libnotify
-      pcre
-      python3
-      sqlite
-    ]
-    ++ lib.optionals buildClient (
-      [
-        freetype
-        libGLU
-        libogg
-        opusfile
-        SDL2
-        wavpack
-        ffmpeg
-        x264
-        vulkan-loader
-        vulkan-headers
-        glslang
-        spirv-tools
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isLinux [
-        libX11
-      ]
-    );
-
-  postPatch = ''
-    substituteInPlace src/engine/shared/storage.cpp \
-      --replace /usr/ $out/
-  '';
-
-  cmakeFlags = [
-    "-DAUTOUPDATE=OFF"
-    "-DCLIENT=${if buildClient then "ON" else "OFF"}"
-  ];
-
-  # Tests loop forever on Darwin for some reason
-  doCheck = !stdenv.hostPlatform.isDarwin;
-  checkTarget = "run_tests";
-
-  postInstall = lib.optionalString (!buildClient) ''
-    # DDNet's CMakeLists.txt automatically installs .desktop
-    # shortcuts and icons for the client, even if the client
-    # is not supposed to be built
-    rm -rf $out/share/applications
-    rm -rf $out/share/icons
-    rm -rf $out/share/metainfo
-  '';
-
-  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Upstream links against <prefix>/lib while it installs this library in <prefix>/lib/ddnet
-    install_name_tool -change "$out/lib/libsteam_api.dylib" "$out/lib/ddnet/libsteam_api.dylib" "$out/bin/DDNet"
-  '';
-
-  meta = with lib; {
-    description = "Teeworlds modification with a unique cooperative gameplay";
-    longDescription = ''
-      DDraceNetwork (DDNet) is an actively maintained version of DDRace,
-      a Teeworlds modification with a unique cooperative gameplay.
-      Help each other play through custom maps with up to 64 players,
-      compete against the best in international tournaments,
-      design your own maps, or run your own server.
-    '';
-    homepage = "https://ddnet.org";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      lom
-      ncfavier
-      Scrumplex
-      sirseruju
-    ];
-    mainProgram = "DDNet";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ed02af407e1..f6a71349973f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16106,7 +16106,6 @@ with pkgs;
   deliantra-maps = callPackage ../games/deliantra/maps.nix { };
   deliantra-data = callPackage ../games/deliantra/data.nix { };
 
-  ddnet = callPackage ../games/ddnet {};
   ddnet-server = ddnet.override { buildClient = false; };
 
   devilutionx = callPackage ../games/devilutionx {
