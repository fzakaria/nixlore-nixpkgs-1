From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] lime3ds: remove
Date: Thu, 20 Mar 2025 15:25:04 +0000
Message-ID: <391588.patch.3651d09c7469@nixpkgs.nixlore.dev>
In-Reply-To: <391588@nixpkgs.nixlore.dev>
References: <391588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391588/commits/3651d09c74693e50133a05e937ee7afd86765956
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

project was superseeded by 'azahar'.
---
 pkgs/by-name/li/lime3ds/package.nix | 187 ----------------------------
 pkgs/top-level/aliases.nix          |   1 +
 2 files changed, 1 insertion(+), 187 deletions(-)
 delete mode 100644 pkgs/by-name/li/lime3ds/package.nix

diff --git a/pkgs/by-name/li/lime3ds/package.nix b/pkgs/by-name/li/lime3ds/package.nix
deleted file mode 100644
index 3b18a88f6e91..000000000000
--- a/pkgs/by-name/li/lime3ds/package.nix
+++ /dev/null
@@ -1,187 +0,0 @@
-{
-  alsa-lib,
-  boost,
-  catch2_3,
-  cmake,
-  cryptopp,
-  cpp-jwt,
-  doxygen,
-  enet,
-  fetchpatch,
-  fetchzip,
-  fmt,
-  ffmpeg_6-headless,
-  gamemode,
-  httplib,
-  inih,
-  lib,
-  libGL,
-  libjack2,
-  libpulseaudio,
-  libunwind,
-  libusb1,
-  nlohmann_json,
-  openal,
-  openssl,
-  pipewire,
-  pkg-config,
-  portaudio,
-  sndio,
-  spirv-tools,
-  soundtouch,
-  stdenv,
-  vulkan-headers,
-  vulkan-loader,
-  xorg,
-  zstd,
-  enableSdl2Frontend ? true,
-  SDL2,
-  enableQt ? true,
-  kdePackages,
-  enableQtTranslations ? enableQt,
-  enableCubeb ? true,
-  cubeb,
-  useDiscordRichPresence ? false,
-  rapidjson,
-}:
-let
-  inherit (lib)
-    optional
-    optionals
-    cmakeBool
-    optionalString
-    getLib
-    makeLibraryPath
-    ;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lime3ds";
-  version = "2119.1";
-
-  src = fetchzip {
-    url = "https://github.com/Lime3DS/Lime3ds-archive/releases/download/${finalAttrs.version}/lime3ds-unified-source-${finalAttrs.version}.tar.xz";
-    hash = "sha256-37KFGCVyc4QW+D00CzN1+lpNYZxCWRkflt7rkIFcdM8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    pkg-config
-  ] ++ lib.optionals enableQt [ kdePackages.wrapQtAppsHook ];
-
-  buildInputs =
-    [
-      alsa-lib
-      boost
-      catch2_3
-      cryptopp
-      cpp-jwt
-      enet
-      fmt
-      ffmpeg_6-headless
-      httplib
-      inih
-      libGL
-      libjack2
-      libpulseaudio
-      libunwind
-      libusb1
-      nlohmann_json
-      openal
-      openssl
-      pipewire
-      portaudio
-      soundtouch
-      sndio
-      spirv-tools
-      vulkan-headers
-      xorg.libX11
-      xorg.libXext
-      zstd
-    ]
-    ++ optionals enableQt (
-      with kdePackages;
-      [
-        qtbase
-        qtmultimedia
-        qttools
-        qtwayland
-      ]
-    )
-    ++ optionals enableSdl2Frontend [ SDL2 ]
-    ++ optionals enableQtTranslations [ kdePackages.qttools ]
-    ++ optionals enableCubeb [ cubeb ]
-    ++ optional useDiscordRichPresence rapidjson;
-
-  patches = [
-    # Fix boost errors
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/Tatsh/tatsh-overlay/fa2f92b888f8c0aab70414ca560b823ffb33b122/games-emulation/lime3ds/files/lime3ds-0002-boost-fix.patch";
-      hash = "sha256-XJogqvQE7I5lVHtvQja0woVlO40blhFOqnoYftIQwJs=";
-    })
-
-    # Fix boost 1.87
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/Tatsh/tatsh-overlay/5c4497d9b67fa6f2fa327b2f2ce4cb5be8c9f2f7/games-emulation/lime3ds/files/lime3ds-0003-boost-1.87-fixes.patch";
-      hash = "sha256-mwfI7fTx9aWF/EjMW3bxoz++A+6ONbNA70tT5nkhDUU=";
-    })
-  ];
-
-  postPatch = ''
-    # Fix file not found when looking in var/empty instead of opt
-    mkdir externals/dynarmic/src/dynarmic/ir/var
-    ln -s ../opt externals/dynarmic/src/dynarmic/ir/var/empty
-
-    # We already know the submodules are present
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "check_submodules_present()" ""
-
-    # Add gamemode
-    substituteInPlace externals/gamemode/include/gamemode_client.h \
-      --replace-fail "libgamemode.so.0" "${getLib gamemode}/lib/libgamemode.so.0"
-  '';
-
-  postInstall =
-    let
-      libs = makeLibraryPath [ vulkan-loader ];
-    in
-    optionalString enableSdl2Frontend ''
-      for binfile in lime3ds lime3ds-room
-      do
-        wrapProgram "$out/bin/$binfile" \
-          --prefix LD_LIBRARY_PATH : ${libs}
-    ''
-    + optionalString enableQt ''
-        qtWrapperArgs+=(
-          --prefix LD_LIBRARY_PATH : ${libs}
-        )
-      done
-    '';
-
-  cmakeFlags =
-    [
-      (cmakeBool "LIME3DS_USE_PRECOMPILED_HEADERS" false)
-      (cmakeBool "USE_SYSTEM_LIBS" true)
-      (cmakeBool "DISABLE_SYSTEM_DYNARMIC" true)
-      (cmakeBool "DISABLE_SYSTEM_GLSLANG" true)
-      (cmakeBool "DISABLE_SYSTEM_LODEPNG" true)
-      (cmakeBool "DISABLE_SYSTEM_VMA" true)
-      (cmakeBool "DISABLE_SYSTEM_XBYAK" true)
-      (cmakeBool "ENABLE_QT" enableQt)
-      (cmakeBool "ENABLE_SDL2_FRONTEND" enableSdl2Frontend)
-      (cmakeBool "ENABLE_CUBEB" enableCubeb)
-      (cmakeBool "USE_DISCORD_PRESENCE" useDiscordRichPresence)
-    ]
-    ++ optionals enableQt [
-      (cmakeBool "ENABLE_QT_TRANSLATION" enableQtTranslations)
-    ];
-
-  meta = {
-    description = "A Nintendo 3DS emulator based on Citra";
-    homepage = "https://github.com/Lime3DS/Lime3ds-archive";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
-    mainProgram = "lime3ds";
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d4b0ff8e5800..84ea0c1fe404 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -822,6 +822,7 @@ mapAliases {
   licensor = throw "'licensor' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   lightdm_gtk_greeter = lightdm-gtk-greeter; # Added 2022-08-01
   lightstep-tracer-cpp = throw "lightstep-tracer-cpp is deprecated since 2022-08-29; the upstream recommends migration to opentelemetry projects.";
+  lime3ds = throw "lime3ds is deprecated, use 'azahar' instead."; # Added 2025-03-22
   limesctl = throw "limesctl has been removed because it is insignificant."; # Added 2024-11-25
   lispPackages_new = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   lispPackages = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
