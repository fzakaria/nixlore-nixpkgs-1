From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnuradio_3_8: nixfmt
Date: Thu, 24 Oct 2024 10:11:14 +0000
Message-ID: <350910.patch.db6e38cee286@nixpkgs.nixlore.dev>
In-Reply-To: <350910@nixpkgs.nixlore.dev>
References: <350910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350910/commits/db6e38cee286251cd0e585eb85a2b56fdda14835
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/3.8.nix | 312 ++++++++++++-----------
 1 file changed, 169 insertions(+), 143 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/3.8.nix b/pkgs/applications/radio/gnuradio/3.8.nix
index b611ef66b825..11fefbb31dab 100644
--- a/pkgs/applications/radio/gnuradio/3.8.nix
+++ b/pkgs/applications/radio/gnuradio/3.8.nix
@@ -1,46 +1,48 @@
-{ lib, stdenv
-, fetchFromGitHub
-, fetchpatch
-, cmake
-# Remove gcc and python references
-, removeReferencesTo
-, pkg-config
-, volk
-, cppunit
-, swig
-, orc
-, boost
-, log4cpp
-, mpir
-, doxygen
-, python
-, codec2
-, gsm
-, thrift
-, fftwFloat
-, alsa-lib
-, libjack2
-, CoreAudio
-, uhd
-, SDL
-, gsl
-, cppzmq
-# Needed only if qt-gui is disabled, from some reason
-, icu
-# GUI related
-, gtk3
-, pango
-, gobject-introspection
-, cairo
-, qt5
-, libsForQt5
-# Features available to override, the list of them is in featuresInfo. They
-# are all turned on by default.
-, features ? {}
-# If one wishes to use a different src or name for a very custom build
-, overrideSrc ? {}
-, pname ? "gnuradio"
-, version ? "3.8.5.0"
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  # Remove gcc and python references
+  removeReferencesTo,
+  pkg-config,
+  volk,
+  cppunit,
+  swig,
+  orc,
+  boost,
+  log4cpp,
+  mpir,
+  doxygen,
+  python,
+  codec2,
+  gsm,
+  thrift,
+  fftwFloat,
+  alsa-lib,
+  libjack2,
+  CoreAudio,
+  uhd,
+  SDL,
+  gsl,
+  cppzmq,
+  # Needed only if qt-gui is disabled, from some reason
+  icu,
+  # GUI related
+  gtk3,
+  pango,
+  gobject-introspection,
+  cairo,
+  qt5,
+  libsForQt5,
+  # Features available to override, the list of them is in featuresInfo. They
+  # are all turned on by default.
+  features ? { },
+  # If one wishes to use a different src or name for a very custom build
+  overrideSrc ? { },
+  pname ? "gnuradio",
+  version ? "3.8.5.0",
 }:
 
 let
@@ -53,11 +55,12 @@ let
         pkg-config
         orc
       ];
-      runtime = [
-        boost
-        log4cpp
-        mpir
-      ]
+      runtime =
+        [
+          boost
+          log4cpp
+          mpir
+        ]
         # when gr-qtgui is disabled, icu needs to be included, otherwise
         # building with boost 1.7x fails
         ++ lib.optionals (!(hasFeature "gr-qtgui")) [ icu ];
@@ -149,17 +152,23 @@ let
       cmakeEnableFlag = "GR_DTV";
     };
     gr-audio = {
-      runtime = []
-        ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib libjack2 ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreAudio ]
-      ;
+      runtime =
+        [ ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [
+          alsa-lib
+          libjack2
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreAudio ];
       cmakeEnableFlag = "GR_AUDIO";
     };
     gr-channels = {
       cmakeEnableFlag = "GR_CHANNELS";
     };
     gr-qtgui = {
-      runtime = [ qt5.qtbase libsForQt5.qwt ];
+      runtime = [
+        qt5.qtbase
+        libsForQt5.qwt
+      ];
       pythonRuntime = [ python.pkgs.pyqt5 ];
       cmakeEnableFlag = "GR_QTGUI";
     };
@@ -190,7 +199,10 @@ let
       cmakeEnableFlag = "GR_VIDEO_SDL";
     };
     gr-vocoder = {
-      runtime = [ codec2 gsm ];
+      runtime = [
+        codec2
+        gsm
+      ];
       cmakeEnableFlag = "GR_VOCODER";
     };
     gr-wavelet = {
@@ -207,96 +219,110 @@ let
       ];
     };
   };
-  shared = (import ./shared.nix {
-    inherit
-      stdenv
-      lib
-      python
-      removeReferencesTo
-      featuresInfo
-      features
-      version
-      sourceSha256
-      overrideSrc
-      fetchFromGitHub
-    ;
-    qt = qt5;
-    gtk = gtk3;
-  });
+  shared = (
+    import ./shared.nix {
+      inherit
+        stdenv
+        lib
+        python
+        removeReferencesTo
+        featuresInfo
+        features
+        version
+        sourceSha256
+        overrideSrc
+        fetchFromGitHub
+        ;
+      qt = qt5;
+      gtk = gtk3;
+    }
+  );
   inherit (shared.passthru) hasFeature; # function
 in
 
-stdenv.mkDerivation (finalAttrs: (shared // {
-  inherit pname version;
-  # Will still evaluate correctly if not used here. It only helps nix-update
-  # find the right file in which version is defined.
-  inherit (shared) src;
-  # Remove failing tests
-  preConfigure = (shared.preConfigure or "") + ''
-    # https://github.com/gnuradio/gnuradio/issues/3801
-    rm gr-blocks/python/blocks/qa_cpp_py_binding.py
-    rm gr-blocks/python/blocks/qa_cpp_py_binding_set.py
-    rm gr-blocks/python/blocks/qa_ctrlport_probes.py
-    # Tests that fail due to numpy deprecations upstream hasn't accomodated to yet.
-    rm gr-fec/python/fec/qa_polar_decoder_sc.py
-    rm gr-fec/python/fec/qa_polar_decoder_sc_list.py
-    rm gr-fec/python/fec/qa_polar_decoder_sc_systematic.py
-    rm gr-fec/python/fec/qa_polar_encoder.py
-    rm gr-fec/python/fec/qa_polar_encoder_systematic.py
-    rm gr-filter/python/filter/qa_freq_xlating_fft_filter.py
-    # Failed with libstdc++ from GCC 13
-    rm gr-filter/python/filter/qa_filterbank.py
-  '';
-  patches = [
-    # Not accepted upstream, see https://github.com/gnuradio/gnuradio/pull/5227
-    ./modtool-newmod-permissions.3_8.patch
-    # Fix compilation with boost 177
-    (fetchpatch {
-      url = "https://github.com/gnuradio/gnuradio/commit/2c767bb260a25b415e8c9c4b3ea37280b2127cec.patch";
-      sha256 = "sha256-l4dSzkXb5s3vcCeuKMMwiKfv83hFI9Yg+EMEX+sl+Uo=";
-    })
-  ];
-  passthru = shared.passthru // {
-    # Deps that are potentially overridden and are used inside GR plugins - the same version must
-    inherit
-      boost
-      volk
-    ;
-    # Used by many gnuradio modules, the same attribute is present in
-    # gnuradio3.10 where there it's spdlog.
-    logLib = log4cpp;
-  } // lib.optionalAttrs (hasFeature "gr-uhd") {
-    inherit uhd;
-  } // lib.optionalAttrs (hasFeature "gr-qtgui") {
-    inherit (libsForQt5) qwt;
-  };
-  cmakeFlags = shared.cmakeFlags
-    # From some reason, if these are not set, libcodec2 and gsm are not
-    # detected properly. The issue is reported upstream:
-    # https://github.com/gnuradio/gnuradio/issues/4278
-    # The above issue was fixed for GR3.9 without a backporting patch.
-    #
-    # NOTE: qradiolink needs libcodec2 to be detected in
-    # order to build, see https://github.com/qradiolink/qradiolink/issues/67
-    ++ lib.optionals (hasFeature "gr-vocoder") [
-      "-DLIBCODEC2_FOUND=TRUE"
-      "-DLIBCODEC2_LIBRARIES=${codec2}/lib/libcodec2${stdenv.hostPlatform.extensions.sharedLibrary}"
-      "-DLIBCODEC2_INCLUDE_DIRS=${codec2}/include"
-      "-DLIBCODEC2_HAS_FREEDV_API=ON"
-      "-DLIBGSM_FOUND=TRUE"
-      "-DLIBGSM_LIBRARIES=${gsm}/lib/libgsm${stdenv.hostPlatform.extensions.sharedLibrary}"
-      "-DLIBGSM_INCLUDE_DIRS=${gsm}/include/gsm"
-    ]
-    ++ lib.optionals (hasFeature "volk" && volk != null) [
-      "-DENABLE_INTERNAL_VOLK=OFF"
-    ]
-  ;
+stdenv.mkDerivation (
+  finalAttrs:
+  (
+    shared
+    // {
+      inherit pname version;
+      # Will still evaluate correctly if not used here. It only helps nix-update
+      # find the right file in which version is defined.
+      inherit (shared) src;
+      # Remove failing tests
+      preConfigure =
+        (shared.preConfigure or "")
+        + ''
+          # https://github.com/gnuradio/gnuradio/issues/3801
+          rm gr-blocks/python/blocks/qa_cpp_py_binding.py
+          rm gr-blocks/python/blocks/qa_cpp_py_binding_set.py
+          rm gr-blocks/python/blocks/qa_ctrlport_probes.py
+          # Tests that fail due to numpy deprecations upstream hasn't accomodated to yet.
+          rm gr-fec/python/fec/qa_polar_decoder_sc.py
+          rm gr-fec/python/fec/qa_polar_decoder_sc_list.py
+          rm gr-fec/python/fec/qa_polar_decoder_sc_systematic.py
+          rm gr-fec/python/fec/qa_polar_encoder.py
+          rm gr-fec/python/fec/qa_polar_encoder_systematic.py
+          rm gr-filter/python/filter/qa_freq_xlating_fft_filter.py
+          # Failed with libstdc++ from GCC 13
+          rm gr-filter/python/filter/qa_filterbank.py
+        '';
+      patches = [
+        # Not accepted upstream, see https://github.com/gnuradio/gnuradio/pull/5227
+        ./modtool-newmod-permissions.3_8.patch
+        # Fix compilation with boost 177
+        (fetchpatch {
+          url = "https://github.com/gnuradio/gnuradio/commit/2c767bb260a25b415e8c9c4b3ea37280b2127cec.patch";
+          sha256 = "sha256-l4dSzkXb5s3vcCeuKMMwiKfv83hFI9Yg+EMEX+sl+Uo=";
+        })
+      ];
+      passthru =
+        shared.passthru
+        // {
+          # Deps that are potentially overridden and are used inside GR plugins - the same version must
+          inherit
+            boost
+            volk
+            ;
+          # Used by many gnuradio modules, the same attribute is present in
+          # gnuradio3.10 where there it's spdlog.
+          logLib = log4cpp;
+        }
+        // lib.optionalAttrs (hasFeature "gr-uhd") {
+          inherit uhd;
+        }
+        // lib.optionalAttrs (hasFeature "gr-qtgui") {
+          inherit (libsForQt5) qwt;
+        };
+      cmakeFlags =
+        shared.cmakeFlags
+        # From some reason, if these are not set, libcodec2 and gsm are not
+        # detected properly. The issue is reported upstream:
+        # https://github.com/gnuradio/gnuradio/issues/4278
+        # The above issue was fixed for GR3.9 without a backporting patch.
+        #
+        # NOTE: qradiolink needs libcodec2 to be detected in
+        # order to build, see https://github.com/qradiolink/qradiolink/issues/67
+        ++ lib.optionals (hasFeature "gr-vocoder") [
+          "-DLIBCODEC2_FOUND=TRUE"
+          "-DLIBCODEC2_LIBRARIES=${codec2}/lib/libcodec2${stdenv.hostPlatform.extensions.sharedLibrary}"
+          "-DLIBCODEC2_INCLUDE_DIRS=${codec2}/include"
+          "-DLIBCODEC2_HAS_FREEDV_API=ON"
+          "-DLIBGSM_FOUND=TRUE"
+          "-DLIBGSM_LIBRARIES=${gsm}/lib/libgsm${stdenv.hostPlatform.extensions.sharedLibrary}"
+          "-DLIBGSM_INCLUDE_DIRS=${gsm}/include/gsm"
+        ]
+        ++ lib.optionals (hasFeature "volk" && volk != null) [
+          "-DENABLE_INTERNAL_VOLK=OFF"
+        ];
 
-  postInstall = shared.postInstall
-    # This is the only python reference worth removing, if needed (3.7 doesn't
-    # set that reference).
-    + lib.optionalString (!hasFeature "python-support") ''
-      remove-references-to -t ${python} $out/lib/cmake/gnuradio/GnuradioConfig.cmake
-    ''
-  ;
-}))
+      postInstall =
+        shared.postInstall
+        # This is the only python reference worth removing, if needed (3.7 doesn't
+        # set that reference).
+        + lib.optionalString (!hasFeature "python-support") ''
+          remove-references-to -t ${python} $out/lib/cmake/gnuradio/GnuradioConfig.cmake
+        '';
+    }
+  )
+)
