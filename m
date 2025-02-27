From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] buildMozillaMach: rework privacy settings
Date: Thu, 27 Feb 2025 23:46:40 +0000
Message-ID: <385672.patch.5cc09848e158@nixpkgs.nixlore.dev>
In-Reply-To: <385672@nixpkgs.nixlore.dev>
References: <385672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385672/commits/5cc09848e15856af5bd6ae1dcded53c39da8325f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renames the options to be in line with RFC 0169.

Removes the `privacySupport` option and provides three more granular options:
- `withDataReporting`, which is required for telemetry, healthchecks, normandy
  and the crash reporter
- `withLocation`, to toggle geolocation support using Google, MLS or Necko-WiFi
- `withWebRTC`, the previous option untied from `privacySupport`
---
 .../networking/browsers/firefox/common.nix    | 64 ++++++++++++-------
 .../networking/browsers/floorp/default.nix    | 13 ++--
 .../networking/browsers/librewolf/default.nix |  2 +-
 .../mailreaders/thunderbird/packages.nix      |  4 +-
 4 files changed, 48 insertions(+), 35 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index df895e719ccd..5dd3c03e48a8 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -116,23 +116,22 @@ in
 , ltoSupport ? (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.is64bit && !stdenv.hostPlatform.isRiscV), overrideCC, buildPackages
 , pgoSupport ? (stdenv.hostPlatform.isLinux && stdenv.hostPlatform == stdenv.buildPlatform), xvfb-run
 , elfhackSupport ? isElfhackPlatform stdenv && !(stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isAarch64)
-, pipewireSupport ? waylandSupport && webrtcSupport
+, pipewireSupport ? waylandSupport && enableWebRTC
 , pulseaudioSupport ? stdenv.hostPlatform.isLinux, libpulseaudio
 , sndioSupport ? stdenv.hostPlatform.isLinux, sndio
 , waylandSupport ? !stdenv.hostPlatform.isDarwin, libxkbcommon, libdrm
 
-## privacy-related options
+## privacy
 
-, privacySupport ? false
+, enableDataReporting ? true
+, enableLocation ? true
+, enableWebRTC ? true
 
-# WARNING: NEVER set any of the options below to `true` by default.
-# Set to `!privacySupport` or `false`.
+, enableCrashReporter ? enableDataReporting && !stdenv.hostPlatform.isRiscV && !stdenv.hostPlatform.isMusl, curl
 
-, crashreporterSupport ? !privacySupport && !stdenv.hostPlatform.isRiscV && !stdenv.hostPlatform.isMusl, curl
-, geolocationSupport ? !privacySupport
-, googleAPISupport ? geolocationSupport
-, mlsAPISupport ? geolocationSupport
-, webrtcSupport ? !privacySupport
+, enableNeckoWiFi ? enableLocation
+, enableGoogleAPI ? enableLocation
+, enableMLSAPI ? enableLocation
 
 # digital rights managemewnt
 
@@ -162,13 +161,27 @@ in
 # > the experience of Firefox users, you won't have any issues using the
 # > official branding.
 , enableOfficialBranding ? true
-}:
+, ...
+}@attrs:
 
 assert stdenv.cc.libc or null != null;
-assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "${pname}: pipewireSupport requires both wayland and webrtc support.";
+assert pipewireSupport -> !waylandSupport || !enableWebRTC -> throw "${pname}: pipewireSupport requires both wayland and webrtc support.";
 assert elfhackSupport -> isElfhackPlatform stdenv;
 
+# removed in 25.05
+assert attrs ? privacySupport -> throw "${pname}: The privacySupport option has been replaced and split into `enableDataReporting`, `enableLocation` and `enableWebRTC`.";
+
 let
+  # Don't use official branding with these features disabled
+  useOfficialBranding =
+    enableOfficialBranding &&
+    enableCrashReporter &&
+    enableDataReporting &&
+    enableGoogleAPI &&
+    enableMLSAPI &&
+    enableWebRTC
+  ;
+
   inherit (lib) enableFeature;
 
   # Target the LLVM version that rustc is built with for LTO.
@@ -242,7 +255,7 @@ buildStdenv.mkDerivation {
   outputs = [
     "out"
   ]
-  ++ lib.optionals crashreporterSupport [ "symbols" ];
+  ++ lib.optionals enableCrashReporter [ "symbols" ];
 
   # Add another configure-build-profiling run before the final configure phase if we build with pgo
   preConfigurePhases = lib.optionals pgoSupport [
@@ -311,7 +324,7 @@ buildStdenv.mkDerivation {
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pkg-config ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ rsync ]
-  ++ lib.optionals crashreporterSupport [ dump_syms patchelf ]
+  ++ lib.optionals enableCrashReporter [ dump_syms patchelf ]
   ++ lib.optionals pgoSupport [ xvfb-run ]
   ++ extraNativeBuildInputs;
 
@@ -328,6 +341,10 @@ buildStdenv.mkDerivation {
     export MOZ_OBJDIR=$(pwd)/objdir
     export MOZBUILD_STATE_PATH=$TMPDIR/mozbuild
 
+    # Optionally deconfigure features that submit data
+    ${lib.optionalString (!enableDataReporting)
+      "export MOZ_DATA_REPORTING=0"}
+
     # Don't try to send libnotify notifications during build
     export MOZ_NOSPAM=1
 
@@ -373,7 +390,7 @@ buildStdenv.mkDerivation {
         LDFLAGS="-Wl,-rpath,$(pwd)/objdir/dist/${binaryName}"
       ''}
     fi
-  '' + lib.optionalString googleAPISupport ''
+  '' + lib.optionalString enableGoogleAPI ''
     # Google API key used by Chromium and Firefox.
     # Note: These are for NixOS/nixpkgs use ONLY. For your own distribution,
     # please get your own set of keys at https://www.chromium.org/developers/how-tos/api-keys/.
@@ -381,13 +398,13 @@ buildStdenv.mkDerivation {
     # 60.5+ & 66+ did split the google API key arguments: https://bugzilla.mozilla.org/show_bug.cgi?id=1531176
     configureFlagsArray+=("--with-google-location-service-api-keyfile=$TMPDIR/google-api-key")
     configureFlagsArray+=("--with-google-safebrowsing-api-keyfile=$TMPDIR/google-api-key")
-  '' + lib.optionalString mlsAPISupport ''
+  '' + lib.optionalString enableMLSAPI ''
     # Mozilla Location services API key
     # Note: These are for NixOS/nixpkgs use ONLY. For your own distribution,
     # please get your own set of keys at https://location.services.mozilla.com/api.
     echo "dfd7836c-d458-4917-98bb-421c82d3c8a0" > $TMPDIR/mls-api-key
     configureFlagsArray+=("--with-mozilla-api-keyfile=$TMPDIR/mls-api-key")
-  '' + lib.optionalString (enableOfficialBranding && !stdenv.hostPlatform.is32bit) ''
+  '' + lib.optionalString (useOfficialBranding && !stdenv.hostPlatform.is32bit) ''
     export MOZILLA_OFFICIAL=1
   '' + lib.optionalString (!requireSigning) ''
     export MOZ_REQUIRE_SIGNING=
@@ -442,12 +459,12 @@ buildStdenv.mkDerivation {
     (enableFeature sndioSupport "sndio")
   ]
   ++ [
-    (enableFeature crashreporterSupport "crashreporter")
+    (enableFeature enableCrashReporter "crashreporter")
     (enableFeature ffmpegSupport "ffmpeg")
-    (enableFeature geolocationSupport "necko-wifi")
+    (enableFeature enableNeckoWiFi "necko-wifi")
     (enableFeature gssSupport "negotiateauth")
     (enableFeature jemallocSupport "jemalloc")
-    (enableFeature webrtcSupport "webrtc")
+    (enableFeature enableWebRTC "webrtc")
 
     (enableFeature debugBuild "debug")
     (if debugBuild then "--enable-profiling" else "--enable-optimize")
@@ -457,7 +474,7 @@ buildStdenv.mkDerivation {
     (enableFeature enableDebugSymbols "debug-symbols")
   ]
   ++ lib.optionals enableDebugSymbols [ "--disable-strip" "--disable-install-strip" ]
-  ++ lib.optional enableOfficialBranding "--enable-official-branding"
+  ++ lib.optionals useOfficialBranding [ "--enable-official-branding" ]
   ++ lib.optional (branding != null) "--with-branding=${branding}"
   ++ extraConfigureFlags;
 
@@ -560,7 +577,7 @@ buildStdenv.mkDerivation {
 
   # Generate build symbols once after the final build
   # https://firefox-source-docs.mozilla.org/crash-reporting/uploading_symbol.html
-  preInstall = lib.optionalString crashreporterSupport ''
+  preInstall = lib.optionalString enableCrashReporter ''
     ./mach buildsymbols
     mkdir -p $symbols/
     cp objdir/dist/*.crashreporter-symbols.zip $symbols/
@@ -593,7 +610,7 @@ buildStdenv.mkDerivation {
     cd ..
   '';
 
-  postFixup = lib.optionalString (crashreporterSupport && buildStdenv.hostPlatform.isLinux) ''
+  postFixup = lib.optionalString (enableCrashReporter && buildStdenv.hostPlatform.isLinux) ''
     patchelf --add-rpath "${lib.makeLibraryPath [ curl ]}" $out/lib/${binaryName}/crashreporter
   '';
 
@@ -623,6 +640,7 @@ buildStdenv.mkDerivation {
     inherit tests;
     inherit gtk3;
     inherit wasiSysRoot;
+    inherit useOfficialBranding;
     version = packageVersion;
   } // extraPassthru;
 
diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index 4eca2c37486a..959d31700f53 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -63,14 +63,9 @@
   {
     # Upstream build configuration can be found at
     # .github/workflows/src/linux/shared/mozconfig_linux_base
-    privacySupport = true;
-    webrtcSupport = true;
     enableOfficialBranding = false;
-    googleAPISupport = true;
-    mlsAPISupport = true;
+    enableDataReporting = false;
+    enableLocation = true;
+    enableWebRTC = true;
   }
-).overrideAttrs
-  (prev: {
-    MOZ_DATA_REPORTING = "";
-    MOZ_TELEMETRY_REPORTING = "";
-  })
+)
diff --git a/pkgs/applications/networking/browsers/librewolf/default.nix b/pkgs/applications/networking/browsers/librewolf/default.nix
index df1ac6fa676f..fd66df3bb810 100644
--- a/pkgs/applications/networking/browsers/librewolf/default.nix
+++ b/pkgs/applications/networking/browsers/librewolf/default.nix
@@ -46,6 +46,6 @@ in
   };
 }).override
   {
-    crashreporterSupport = false;
+    enableCrashReporter = false;
     enableOfficialBranding = false;
   }
diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index 47fa89ee9c88..4329cc707fba 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -72,8 +72,8 @@ let
       };
     }).override
       {
-        geolocationSupport = false;
-        webrtcSupport = false;
+        withLocation = false;
+        withWebRTC = false;
 
         pgoSupport = false; # console.warn: feeds: "downloadFeed: network connection unavailable"
 
