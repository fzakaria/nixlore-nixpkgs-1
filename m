From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] lsp-plugins: migrate to by-name
Date: Wed, 22 Jan 2025 21:28:47 +0000
Message-ID: <375938.patch.62479cf8f9a7@nixpkgs.nixlore.dev>
In-Reply-To: <375938@nixpkgs.nixlore.dev>
References: <375938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375938/commits/62479cf8f9a752b4d558a8006017fd5127e63420
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/lsp-plugins/default.nix             | 147 -----------------
 pkgs/by-name/ls/lsp-plugins/package.nix       | 151 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 151 insertions(+), 149 deletions(-)
 delete mode 100644 pkgs/applications/audio/lsp-plugins/default.nix
 create mode 100644 pkgs/by-name/ls/lsp-plugins/package.nix

diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
deleted file mode 100644
index ab7cc30c16b3..000000000000
--- a/pkgs/applications/audio/lsp-plugins/default.nix
+++ /dev/null
@@ -1,147 +0,0 @@
-{
-  lib,
-  stdenv,
-  cairo,
-  fetchurl,
-  gst_all_1,
-  jack2,
-  ladspaH,
-  libGL,
-  libGLU,
-  libXrandr,
-  libsndfile,
-  lv2,
-  php,
-  pkg-config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lsp-plugins";
-  version = "1.2.20";
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-  ];
-
-  src = fetchurl {
-    url = "https://github.com/lsp-plugins/lsp-plugins/releases/download/${finalAttrs.version}/lsp-plugins-src-${finalAttrs.version}.tar.gz";
-    hash = "sha256-yohg3Ka/see8q6NCwVPl/F06AlyR22akQz43gp+1kck=";
-  };
-
-  # By default, GStreamer plugins are installed right alongside GStreamer itself
-  # We can't do that in Nixpkgs, so lets install it to $out/lib like other plugins
-  postPatch = ''
-    substituteInPlace modules/lsp-plugin-fw/src/Makefile \
-      --replace-fail '$(shell pkg-config --variable=pluginsdir gstreamer-1.0)' '$(LIBDIR)/gstreamer-1.0'
-  '';
-
-  nativeBuildInputs = [
-    php
-    pkg-config
-  ];
-
-  buildInputs = [
-    cairo
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
-    jack2
-    ladspaH
-    libGL
-    libGLU
-    libXrandr
-    libsndfile
-    lv2
-  ];
-
-  makeFlags = [
-    "ETCDIR=${placeholder "out"}/etc"
-    "PREFIX=${placeholder "out"}"
-    "SHAREDDIR=${placeholder "out"}/share"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-DLSP_NO_EXPERIMENTAL";
-
-  configurePhase = ''
-    runHook preConfigure
-
-    make $makeFlags config
-
-    runHook postConfigure
-  '';
-
-  doCheck = true;
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Collection of open-source audio plugins";
-    longDescription = ''
-      Compatible with the following formats:
-
-      - CLAP - set of plugins for Clever Audio Plugins API
-      - LADSPA - set of plugins for Linux Audio Developer's Simple Plugin API
-      - LV2 - set of plugins and UIs for Linux Audio Developer's Simple Plugin API (LADSPA) version 2
-      - LinuxVST - set of plugins and UIs for Steinberg's VST 2.4 format ported on GNU/Linux Platform
-      - JACK - Standalone versions for JACK Audio connection Kit with UI
-
-      Contains the following plugins (https://lsp-plug.in/?page=plugins)
-
-      Equalizers:
-      - Fliter
-      - Graphic Equalizer
-      - Parametric Equalizer
-      Dynamic Processing:
-      - Compressor
-      - Dynamic Processor
-      - Expander
-      - Gate
-      - Limiter
-      Multiband Dynamic Processing:
-      - GOTT Compressor
-      - Multiband Compressor
-      - Multiband Dynamics Processor
-      - Multiband Expander
-      - Multiband Gate
-      - Multiband Limiter
-      Convolution / Reverb processing:
-      - Impulse Responses
-      - Impulse Reverb
-      - Room Builder
-      Delay Effects:
-      - Artistic Delay
-      - Compensation Delay
-      - Slap-back Delay
-      Analyzers:
-      - Oscilloscope
-      - Phase Detector
-      - Spectrum Analyzer
-      Multiband Processing:
-      - Crossover
-      Samplers:
-      - Multisampler
-      - Sampler
-      Generators / Oscillators:
-      - Noise Generator
-      - Oscillator
-      Utilitary Plugins:
-      - A/B Test Plugin
-      - Flanger
-      - Latency Meter
-      - Loudness Compensator
-      - Mixer
-      - Profiler
-      - Surge Filter
-      - Trigger
-    '';
-    homepage = "https://lsp-plug.in";
-    changelog = "https://github.com/lsp-plugins/lsp-plugins/releases/tag/${finalAttrs.version}";
-    maintainers = with lib.maintainers; [
-      magnetophon
-      PowerUser64
-    ];
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ls/lsp-plugins/package.nix b/pkgs/by-name/ls/lsp-plugins/package.nix
new file mode 100644
index 000000000000..02a3f8f0b6b9
--- /dev/null
+++ b/pkgs/by-name/ls/lsp-plugins/package.nix
@@ -0,0 +1,151 @@
+{
+  lib,
+  stdenv,
+  cairo,
+  fetchurl,
+  gst_all_1,
+  jack2,
+  ladspaH,
+  libGL,
+  libGLU,
+  libXrandr,
+  libsndfile,
+  lv2,
+  php82,
+  pkg-config,
+}:
+
+let
+  php = php82;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lsp-plugins";
+  version = "1.2.20";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  src = fetchurl {
+    url = "https://github.com/lsp-plugins/lsp-plugins/releases/download/${finalAttrs.version}/lsp-plugins-src-${finalAttrs.version}.tar.gz";
+    hash = "sha256-yohg3Ka/see8q6NCwVPl/F06AlyR22akQz43gp+1kck=";
+  };
+
+  # By default, GStreamer plugins are installed right alongside GStreamer itself
+  # We can't do that in Nixpkgs, so lets install it to $out/lib like other plugins
+  postPatch = ''
+    substituteInPlace modules/lsp-plugin-fw/src/Makefile \
+      --replace-fail '$(shell pkg-config --variable=pluginsdir gstreamer-1.0)' '$(LIBDIR)/gstreamer-1.0'
+  '';
+
+  nativeBuildInputs = [
+    php
+    pkg-config
+  ];
+
+  buildInputs = [
+    cairo
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
+    jack2
+    ladspaH
+    libGL
+    libGLU
+    libXrandr
+    libsndfile
+    lv2
+  ];
+
+  makeFlags = [
+    "ETCDIR=${placeholder "out"}/etc"
+    "PREFIX=${placeholder "out"}"
+    "SHAREDDIR=${placeholder "out"}/share"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-DLSP_NO_EXPERIMENTAL";
+
+  configurePhase = ''
+    runHook preConfigure
+
+    make $makeFlags config
+
+    runHook postConfigure
+  '';
+
+  doCheck = true;
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Collection of open-source audio plugins";
+    longDescription = ''
+      Compatible with the following formats:
+
+      - CLAP - set of plugins for Clever Audio Plugins API
+      - LADSPA - set of plugins for Linux Audio Developer's Simple Plugin API
+      - LV2 - set of plugins and UIs for Linux Audio Developer's Simple Plugin API (LADSPA) version 2
+      - LinuxVST - set of plugins and UIs for Steinberg's VST 2.4 format ported on GNU/Linux Platform
+      - JACK - Standalone versions for JACK Audio connection Kit with UI
+
+      Contains the following plugins (https://lsp-plug.in/?page=plugins)
+
+      Equalizers:
+      - Fliter
+      - Graphic Equalizer
+      - Parametric Equalizer
+      Dynamic Processing:
+      - Compressor
+      - Dynamic Processor
+      - Expander
+      - Gate
+      - Limiter
+      Multiband Dynamic Processing:
+      - GOTT Compressor
+      - Multiband Compressor
+      - Multiband Dynamics Processor
+      - Multiband Expander
+      - Multiband Gate
+      - Multiband Limiter
+      Convolution / Reverb processing:
+      - Impulse Responses
+      - Impulse Reverb
+      - Room Builder
+      Delay Effects:
+      - Artistic Delay
+      - Compensation Delay
+      - Slap-back Delay
+      Analyzers:
+      - Oscilloscope
+      - Phase Detector
+      - Spectrum Analyzer
+      Multiband Processing:
+      - Crossover
+      Samplers:
+      - Multisampler
+      - Sampler
+      Generators / Oscillators:
+      - Noise Generator
+      - Oscillator
+      Utilitary Plugins:
+      - A/B Test Plugin
+      - Flanger
+      - Latency Meter
+      - Loudness Compensator
+      - Mixer
+      - Profiler
+      - Surge Filter
+      - Trigger
+    '';
+    homepage = "https://lsp-plug.in";
+    changelog = "https://github.com/lsp-plugins/lsp-plugins/releases/tag/${finalAttrs.version}";
+    maintainers = with lib.maintainers; [
+      magnetophon
+      PowerUser64
+    ];
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 941bead4d7ca..7ca1a17786a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14209,8 +14209,6 @@ with pkgs;
     portaudio = null;
   };
 
-  lsp-plugins = callPackage ../applications/audio/lsp-plugins { php = php82; };
-
   luminanceHDR = libsForQt5.callPackage ../applications/graphics/luminance-hdr { };
 
   luddite = with python3Packages; toPythonApplication luddite;
