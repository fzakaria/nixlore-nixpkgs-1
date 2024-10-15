From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] audacity: format with nixfmt-rfc-style
Date: Tue, 15 Oct 2024 19:14:15 +0000
Message-ID: <348861.patch.0ee4e13f4b85@nixpkgs.nixlore.dev>
In-Reply-To: <348861@nixpkgs.nixlore.dev>
References: <348861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348861/commits/0ee4e13f4b85192681d451610a7b474884b9ca71
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audacity/package.nix | 295 ++++++++++++++-------------
 1 file changed, 156 insertions(+), 139 deletions(-)

diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index 629bad6526a1..69570bfd7bf2 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -1,59 +1,60 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, cmake
-, makeWrapper
-, wrapGAppsHook3
-, pkg-config
-, python3
-, gettext
-, file
-, libvorbis
-, libmad
-, libjack2
-, lv2
-, lilv
-, mpg123
-, opusfile
-, rapidjson
-, serd
-, sord
-, sqlite
-, sratom
-, suil
-, libsndfile
-, soxr
-, flac
-, lame
-, twolame
-, expat
-, libid3tag
-, libopus
-, libuuid
-, ffmpeg
-, soundtouch
-, pcre
-, portaudio # given up fighting their portaudio.patch?
-, portmidi
-, linuxHeaders
-, alsa-lib
-, at-spi2-core
-, dbus
-, libepoxy
-, libXdmcp
-, libXtst
-, libpthreadstubs
-, libsbsms_2_3_0
-, libselinux
-, libsepol
-, libxkbcommon
-, util-linux
-, wavpack
-, wxGTK32
-, gtk3
-, libpng
-, libjpeg
-, darwin
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  makeWrapper,
+  wrapGAppsHook3,
+  pkg-config,
+  python3,
+  gettext,
+  file,
+  libvorbis,
+  libmad,
+  libjack2,
+  lv2,
+  lilv,
+  mpg123,
+  opusfile,
+  rapidjson,
+  serd,
+  sord,
+  sqlite,
+  sratom,
+  suil,
+  libsndfile,
+  soxr,
+  flac,
+  lame,
+  twolame,
+  expat,
+  libid3tag,
+  libopus,
+  libuuid,
+  ffmpeg,
+  soundtouch,
+  pcre,
+  portaudio, # given up fighting their portaudio.patch?
+  portmidi,
+  linuxHeaders,
+  alsa-lib,
+  at-spi2-core,
+  dbus,
+  libepoxy,
+  libXdmcp,
+  libXtst,
+  libpthreadstubs,
+  libsbsms_2_3_0,
+  libselinux,
+  libsepol,
+  libxkbcommon,
+  util-linux,
+  wavpack,
+  wxGTK32,
+  gtk3,
+  libpng,
+  libjpeg,
+  darwin,
 }:
 
 # TODO
@@ -70,79 +71,90 @@ stdenv.mkDerivation rec {
     hash = "sha256-72k79UFxhk8JUCnMzbU9lZ0Ua3Ui41EkhPGSnGkf9mE=";
   };
 
-  postPatch = ''
-    mkdir src/private
-    substituteInPlace scripts/build/macOS/fix_bundle.py \
-      --replace "path.startswith('/usr/lib/')" "path.startswith('${builtins.storeDir}')"
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace libraries/lib-files/FileNames.cpp \
-      --replace /usr/include/linux/magic.h ${linuxHeaders}/include/linux/magic.h
-  '' + lib.optionalString (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11.0") ''
-    sed -z -i "s/NSAppearanceName.*systemAppearance//" src/AudacityApp.mm
-  '';
+  postPatch =
+    ''
+      mkdir src/private
+      substituteInPlace scripts/build/macOS/fix_bundle.py \
+        --replace "path.startswith('/usr/lib/')" "path.startswith('${builtins.storeDir}')"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace libraries/lib-files/FileNames.cpp \
+        --replace /usr/include/linux/magic.h ${linuxHeaders}/include/linux/magic.h
+    ''
+    +
+      lib.optionalString
+        (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11.0")
+        ''
+          sed -z -i "s/NSAppearanceName.*systemAppearance//" src/AudacityApp.mm
+        '';
 
-  nativeBuildInputs = [
-    cmake
-    gettext
-    pkg-config
-    python3
-    makeWrapper
-    wrapGAppsHook3
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    linuxHeaders
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+      gettext
+      pkg-config
+      python3
+      makeWrapper
+      wrapGAppsHook3
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      linuxHeaders
+    ];
 
-  buildInputs = [
-    expat
-    ffmpeg
-    file
-    flac
-    gtk3
-    lame
-    libid3tag
-    libjack2
-    libmad
-    libopus
-    libsbsms_2_3_0
-    libsndfile
-    libvorbis
-    lilv
-    lv2
-    mpg123
-    opusfile
-    pcre
-    portmidi
-    rapidjson
-    serd
-    sord
-    soundtouch
-    soxr
-    sqlite
-    sratom
-    suil
-    twolame
-    portaudio
-    wavpack
-    wxGTK32
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib # for portaudio
-    at-spi2-core
-    dbus
-    libepoxy
-    libXdmcp
-    libXtst
-    libpthreadstubs
-    libxkbcommon
-    libselinux
-    libsepol
-    libuuid
-    util-linux
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.AppKit
-    darwin.apple_sdk.frameworks.CoreAudioKit # for portaudio
-    libpng
-    libjpeg
-  ];
+  buildInputs =
+    [
+      expat
+      ffmpeg
+      file
+      flac
+      gtk3
+      lame
+      libid3tag
+      libjack2
+      libmad
+      libopus
+      libsbsms_2_3_0
+      libsndfile
+      libvorbis
+      lilv
+      lv2
+      mpg123
+      opusfile
+      pcre
+      portmidi
+      rapidjson
+      serd
+      sord
+      soundtouch
+      soxr
+      sqlite
+      sratom
+      suil
+      twolame
+      portaudio
+      wavpack
+      wxGTK32
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib # for portaudio
+      at-spi2-core
+      dbus
+      libepoxy
+      libXdmcp
+      libXtst
+      libpthreadstubs
+      libxkbcommon
+      libselinux
+      libsepol
+      libuuid
+      util-linux
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.AppKit
+      darwin.apple_sdk.frameworks.CoreAudioKit # for portaudio
+      libpng
+      libjpeg
+    ];
 
   cmakeFlags = [
     "-DAUDACITY_BUILD_LEVEL=2"
@@ -175,17 +187,19 @@ stdenv.mkDerivation rec {
   # Replace audacity's wrapper, to:
   # - put it in the right place, it shouldn't be in "$out/audacity"
   # - Add the ffmpeg dynamic dependency
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    wrapProgram "$out/bin/audacity" \
-      "''${gappsWrapperArgs[@]}" \
-      --prefix LD_LIBRARY_PATH : "$out/lib/audacity":${lib.makeLibraryPath [ ffmpeg ]} \
-      --suffix AUDACITY_MODULES_PATH : "$out/lib/audacity/modules" \
-      --suffix AUDACITY_PATH : "$out/share/audacity"
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/{Applications,bin}
-    mv $out/Audacity.app $out/Applications/
-    makeWrapper $out/Applications/Audacity.app/Contents/MacOS/Audacity $out/bin/audacity
-  '';
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram "$out/bin/audacity" \
+        "''${gappsWrapperArgs[@]}" \
+        --prefix LD_LIBRARY_PATH : "$out/lib/audacity":${lib.makeLibraryPath [ ffmpeg ]} \
+        --suffix AUDACITY_MODULES_PATH : "$out/lib/audacity/modules" \
+        --suffix AUDACITY_PATH : "$out/share/audacity"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/{Applications,bin}
+      mv $out/Audacity.app $out/Applications/
+      makeWrapper $out/Applications/Audacity.app/Contents/MacOS/Audacity $out/bin/audacity
+    '';
 
   meta = with lib; {
     description = "Sound editor with graphical UI";
@@ -201,7 +215,10 @@ stdenv.mkDerivation rec {
       # Documentation.
       cc-by-30
     ];
-    maintainers = with maintainers; [ veprbl wegank ];
+    maintainers = with maintainers; [
+      veprbl
+      wegank
+    ];
     platforms = platforms.unix;
   };
 }
