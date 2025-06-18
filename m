From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ardour: run treefmt
Date: Wed, 18 Jun 2025 13:14:14 +0000
Message-ID: <417840.patch.0fb42184eac1@nixpkgs.nixlore.dev>
In-Reply-To: <417840@nixpkgs.nixlore.dev>
References: <417840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417840/commits/0fb42184eac122a9d8ab3aacf3d083deeae22982
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b18313301158474a1d715d1c2a1d3df2e332f39d)
---
 pkgs/applications/audio/ardour/default.nix | 318 +++++++++++----------
 1 file changed, 161 insertions(+), 157 deletions(-)

diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
index fcd55f4d2784..688e9e92599e 100644
--- a/pkgs/applications/audio/ardour/default.nix
+++ b/pkgs/applications/audio/ardour/default.nix
@@ -62,175 +62,179 @@
   optimize ? true, # disable to print Lua DSP script output to stdout
   videoSupport ? true,
 }:
-stdenv.mkDerivation (finalAttrs: let
-  majorVersion = lib.versions.major finalAttrs.version;
-in {
-  pname = "ardour";
-  version = "8.12";
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    majorVersion = lib.versions.major finalAttrs.version;
+  in
+  {
+    pname = "ardour";
+    version = "8.12";
 
-  # We can't use `fetchFromGitea` here, as attempting to fetch release archives from git.ardour.org
-  # result in an empty archive. See https://tracker.ardour.org/view.php?id=7328 for more info.
-  src = fetchgit {
-    url = "git://git.ardour.org/ardour/ardour.git";
-    rev = finalAttrs.version;
-    hash = "sha256-4IgBQ53cwPA35YwNQyo+qBqsMGv+TLn6w1zaDX97erE=";
-  };
+    # We can't use `fetchFromGitea` here, as attempting to fetch release archives from git.ardour.org
+    # result in an empty archive. See https://tracker.ardour.org/view.php?id=7328 for more info.
+    src = fetchgit {
+      url = "git://git.ardour.org/ardour/ardour.git";
+      rev = finalAttrs.version;
+      hash = "sha256-4IgBQ53cwPA35YwNQyo+qBqsMGv+TLn6w1zaDX97erE=";
+    };
 
-  bundledContent = fetchzip {
-    url = "https://web.archive.org/web/20221026200824/http://stuff.ardour.org/loops/ArdourBundledMedia.zip";
-    hash = "sha256-IbPQWFeyMuvCoghFl1ZwZNNcSvLNsH84rGArXnw+t7A=";
-    # archive does not contain a single folder at the root
-    stripRoot = false;
-  };
+    bundledContent = fetchzip {
+      url = "https://web.archive.org/web/20221026200824/http://stuff.ardour.org/loops/ArdourBundledMedia.zip";
+      hash = "sha256-IbPQWFeyMuvCoghFl1ZwZNNcSvLNsH84rGArXnw+t7A=";
+      # archive does not contain a single folder at the root
+      stripRoot = false;
+    };
 
-  patches = [
-    # AS=as in the environment causes build failure https://tracker.ardour.org/view.php?id=8096
-    ./as-flags.patch
-    ./default-plugin-search-paths.patch
-  ];
-
-  # Ardour's wscript requires git revision and date to be available.
-  # Since they are not, let's generate the file manually.
-  postPatch = ''
-    printf '#include "libs/ardour/ardour/revision.h"\nnamespace ARDOUR { const char* revision = "${finalAttrs.version}"; const char* date = ""; }\n' > libs/ardour/revision.cc
-    sed 's|/usr/include/libintl.h|${glibc.dev}/include/libintl.h|' -i wscript
-    patchShebangs ./tools/
-    substituteInPlace libs/ardour/video_tools_paths.cc \
-      --replace-fail 'ffmpeg_exe = X_("");' 'ffmpeg_exe = X_("${ffmpeg}/bin/ffmpeg");' \
-      --replace-fail 'ffprobe_exe = X_("");' 'ffprobe_exe = X_("${ffmpeg}/bin/ffprobe");'
-  '';
+    patches = [
+      # AS=as in the environment causes build failure https://tracker.ardour.org/view.php?id=8096
+      ./as-flags.patch
+      ./default-plugin-search-paths.patch
+    ];
 
-  nativeBuildInputs = [
-    doxygen
-    graphviz # for dot
-    itstool
-    makeWrapper
-    perl
-    pkg-config
-    python3
-    wafHook
-  ];
+    # Ardour's wscript requires git revision and date to be available.
+    # Since they are not, let's generate the file manually.
+    postPatch = ''
+      printf '#include "libs/ardour/ardour/revision.h"\nnamespace ARDOUR { const char* revision = "${finalAttrs.version}"; const char* date = ""; }\n' > libs/ardour/revision.cc
+      sed 's|/usr/include/libintl.h|${glibc.dev}/include/libintl.h|' -i wscript
+      patchShebangs ./tools/
+      substituteInPlace libs/ardour/video_tools_paths.cc \
+        --replace-fail 'ffmpeg_exe = X_("");' 'ffmpeg_exe = X_("${ffmpeg}/bin/ffmpeg");' \
+        --replace-fail 'ffprobe_exe = X_("");' 'ffprobe_exe = X_("${ffmpeg}/bin/ffprobe");'
+    '';
 
-  buildInputs =
-    [
-      alsa-lib
-      aubio
-      boost
-      cairomm
-      cppunit
-      curl
-      dbus
-      ffmpeg
-      fftw
-      fftwSinglePrec
-      flac
-      fluidsynth
-      glibmm
-      gtkmm2
-      hidapi
+    nativeBuildInputs = [
+      doxygen
+      graphviz # for dot
       itstool
-      kissfft
-      libarchive
-      libjack2
-      liblo
-      libltc
-      libogg
-      libpulseaudio
-      librdf_rasqal
-      libsamplerate
-      libsigcxx
-      libsndfile
-      libusb1
-      libuv
-      libwebsockets
-      libxml2
-      libxslt
-      lilv
-      lrdf
-      lv2
-      pango
+      makeWrapper
       perl
+      pkg-config
       python3
-      qm-dsp
-      readline
-      rubberband
-      serd
-      sord
-      soundtouch
-      sratom
-      suil
-      taglib
-      vamp-plugin-sdk
-    ]
-    ++ lib.optionals videoSupport [
-      harvid
-      xjadeo
+      wafHook
     ];
 
-  wafConfigureFlags = [
-    "--cxx17"
-    "--docs"
-    "--freedesktop"
-    "--no-phone-home"
-    "--ptformat"
-    "--run-tests"
-    "--test"
-    # since we don't have https://github.com/agfline/LibAAF yet,
-    # we need to use some of ardours internal libs, see:
-    # https://discourse.ardour.org/t/ardour-8-2-released/109615/6
-    # and
-    # https://discourse.ardour.org/t/ardour-8-2-released/109615/8
-    # "--use-external-libs"
-  ] ++ lib.optional optimize "--optimize";
+    buildInputs =
+      [
+        alsa-lib
+        aubio
+        boost
+        cairomm
+        cppunit
+        curl
+        dbus
+        ffmpeg
+        fftw
+        fftwSinglePrec
+        flac
+        fluidsynth
+        glibmm
+        gtkmm2
+        hidapi
+        itstool
+        kissfft
+        libarchive
+        libjack2
+        liblo
+        libltc
+        libogg
+        libpulseaudio
+        librdf_rasqal
+        libsamplerate
+        libsigcxx
+        libsndfile
+        libusb1
+        libuv
+        libwebsockets
+        libxml2
+        libxslt
+        lilv
+        lrdf
+        lv2
+        pango
+        perl
+        python3
+        qm-dsp
+        readline
+        rubberband
+        serd
+        sord
+        soundtouch
+        sratom
+        suil
+        taglib
+        vamp-plugin-sdk
+      ]
+      ++ lib.optionals videoSupport [
+        harvid
+        xjadeo
+      ];
 
-  postInstall =
-    ''
-      # wscript does not install these for some reason
-      install -vDm 644 "build/gtk2_ardour/ardour.xml" \
-        -t "$out/share/mime/packages"
-      install -vDm 644 "build/gtk2_ardour/ardour${majorVersion}.desktop" \
-        -t "$out/share/applications"
-      for size in 16 22 32 48 256 512; do
-        install -vDm 644 "gtk2_ardour/resources/Ardour-icon_''${size}px.png" \
-          "$out/share/icons/hicolor/''${size}x''${size}/apps/ardour${majorVersion}.png"
-      done
-      install -vDm 644 "ardour.1"* -t "$out/share/man/man1"
+    wafConfigureFlags = [
+      "--cxx17"
+      "--docs"
+      "--freedesktop"
+      "--no-phone-home"
+      "--ptformat"
+      "--run-tests"
+      "--test"
+      # since we don't have https://github.com/agfline/LibAAF yet,
+      # we need to use some of ardours internal libs, see:
+      # https://discourse.ardour.org/t/ardour-8-2-released/109615/6
+      # and
+      # https://discourse.ardour.org/t/ardour-8-2-released/109615/8
+      # "--use-external-libs"
+    ] ++ lib.optional optimize "--optimize";
 
-      # install additional bundled beats, chords and progressions
-      cp -rp "${finalAttrs.bundledContent}"/* "$out/share/ardour${majorVersion}/media"
-    ''
-    + lib.optionalString videoSupport ''
-      # `harvid` and `xjadeo` must be accessible in `PATH` for video to work.
-      wrapProgram "$out/bin/ardour${majorVersion}" \
-        --prefix PATH : "${
-          lib.makeBinPath [
-            harvid
-            xjadeo
-          ]
-        }"
-    '';
+    postInstall =
+      ''
+        # wscript does not install these for some reason
+        install -vDm 644 "build/gtk2_ardour/ardour.xml" \
+          -t "$out/share/mime/packages"
+        install -vDm 644 "build/gtk2_ardour/ardour${majorVersion}.desktop" \
+          -t "$out/share/applications"
+        for size in 16 22 32 48 256 512; do
+          install -vDm 644 "gtk2_ardour/resources/Ardour-icon_''${size}px.png" \
+            "$out/share/icons/hicolor/''${size}x''${size}/apps/ardour${majorVersion}.png"
+        done
+        install -vDm 644 "ardour.1"* -t "$out/share/man/man1"
 
-  LINKFLAGS = "-lpthread";
+        # install additional bundled beats, chords and progressions
+        cp -rp "${finalAttrs.bundledContent}"/* "$out/share/ardour${majorVersion}/media"
+      ''
+      + lib.optionalString videoSupport ''
+        # `harvid` and `xjadeo` must be accessible in `PATH` for video to work.
+        wrapProgram "$out/bin/ardour${majorVersion}" \
+          --prefix PATH : "${
+            lib.makeBinPath [
+              harvid
+              xjadeo
+            ]
+          }"
+      '';
 
-  meta = {
-    description = "Multi-track hard disk recording software";
-    longDescription = ''
-      Ardour is a digital audio workstation (DAW), You can use it to
-      record, edit and mix multi-track audio and midi. Produce your
-      own CDs. Mix video soundtracks. Experiment with new ideas about
-      music and sound.
+    LINKFLAGS = "-lpthread";
 
-      Please consider supporting the ardour project financially:
-      https://community.ardour.org/donate
-    '';
-    homepage = "https://ardour.org/";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "ardour8";
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      magnetophon
-      mitchmindtree
-      ryand56
-    ];
-  };
-})
+    meta = {
+      description = "Multi-track hard disk recording software";
+      longDescription = ''
+        Ardour is a digital audio workstation (DAW), You can use it to
+        record, edit and mix multi-track audio and midi. Produce your
+        own CDs. Mix video soundtracks. Experiment with new ideas about
+        music and sound.
+
+        Please consider supporting the ardour project financially:
+        https://community.ardour.org/donate
+      '';
+      homepage = "https://ardour.org/";
+      license = lib.licenses.gpl2Plus;
+      mainProgram = "ardour8";
+      platforms = lib.platforms.linux;
+      maintainers = with lib.maintainers; [
+        magnetophon
+        mitchmindtree
+        ryand56
+      ];
+    };
+  }
+)
