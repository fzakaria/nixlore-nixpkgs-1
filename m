From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtwebengine: fix build on darwin
Date: Tue, 14 May 2024 10:56:32 +0000
Message-ID: <311625.patch.69704c13aec8@nixpkgs.nixlore.dev>
In-Reply-To: <311625@nixpkgs.nixlore.dev>
References: <311625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311625/commits/69704c13aec81aff613329fc5b58eb0aa85d1a18
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtwebengine.nix    |  5 ++
 ...ine-darwin-no-copy-certificate-chain.patch | 17 +++++
 ...webengine-darwin-no-low-latency-flag.patch | 67 +++++++++++++++++++
 ...webengine-darwin-no-safe-area-insets.patch | 38 +++++++++++
 .../qtwebengine-darwin-no-stage-manager.patch | 24 +++++++
 5 files changed, 151 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-copy-certificate-chain.patch
 create mode 100644 pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-low-latency-flag.patch
 create mode 100644 pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-safe-area-insets.patch
 create mode 100644 pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-stage-manager.patch

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
index e6f785cd833c..1b34172521a2 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
@@ -122,6 +122,11 @@ qtModule {
   hardeningDisable = [ "format" ];
 
   patches = [
+    # removes macOS 12+ dependencies
+    ../patches/qtwebengine-darwin-no-low-latency-flag.patch
+    ../patches/qtwebengine-darwin-no-copy-certificate-chain.patch
+    ../patches/qtwebengine-darwin-no-safe-area-insets.patch
+    ../patches/qtwebengine-darwin-no-stage-manager.patch
     # Don't assume /usr/share/X11, and also respect the XKB_CONFIG_ROOT
     # environment variable, since NixOS relies on it working.
     # See https://github.com/NixOS/nixpkgs/issues/226484 for more context.
diff --git a/pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-copy-certificate-chain.patch b/pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-copy-certificate-chain.patch
new file mode 100644
index 000000000000..cbde4743ed7a
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-copy-certificate-chain.patch
@@ -0,0 +1,17 @@
+diff --git a/src/3rdparty/chromium/net/cert/x509_util_apple.cc b/src/3rdparty/chromium/net/cert/x509_util_apple.cc
+index 415acbd5a..f59737180 100644
+--- a/src/3rdparty/chromium/net/cert/x509_util_apple.cc
++++ b/src/3rdparty/chromium/net/cert/x509_util_apple.cc
+@@ -147,10 +147,12 @@ SHA256HashValue CalculateFingerprint256(SecCertificateRef cert) {
+ 
+ base::apple::ScopedCFTypeRef<CFArrayRef> CertificateChainFromSecTrust(
+     SecTrustRef trust) {
++#if 0
+   if (__builtin_available(macOS 12.0, iOS 15.0, *)) {
+     return base::apple::ScopedCFTypeRef<CFArrayRef>(
+         SecTrustCopyCertificateChain(trust));
+   }
++#endif
+ 
+ // TODO(crbug.com/1426476): Remove code when it is no longer needed.
+ #if (BUILDFLAG(IS_MAC) &&                                    \
diff --git a/pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-low-latency-flag.patch b/pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-low-latency-flag.patch
new file mode 100644
index 000000000000..1e0e4ea854ea
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-low-latency-flag.patch
@@ -0,0 +1,67 @@
+diff --git a/src/3rdparty/chromium/media/gpu/mac/vt_video_encode_accelerator_mac.cc b/src/3rdparty/chromium/media/gpu/mac/vt_video_encode_accelerator_mac.cc
+index 06e1d311a..fb4bf1881 100644
+--- a/src/3rdparty/chromium/media/gpu/mac/vt_video_encode_accelerator_mac.cc
++++ b/src/3rdparty/chromium/media/gpu/mac/vt_video_encode_accelerator_mac.cc
+@@ -34,7 +34,9 @@
+ // EnableLowLatencyRateControl flag. The flag is actually supported since 11.3,
+ // but there we see frame drops even with ample bitrate budget. Excessive frame
+ // drops were fixed in 12.0.1.
++#if 0
+ #define LOW_LATENCY_AND_SVC_AVAILABLE_VER 12.0.1
++#endif
+ 
+ namespace media {
+ 
+@@ -69,16 +71,20 @@ bool IsSVCSupported(const VideoCodec& codec) {
+ #if BUILDFLAG(ENABLE_HEVC_PARSER_AND_HW_DECODER) && defined(ARCH_CPU_ARM_FAMILY)
+   // macOS 14.0+ support SVC HEVC encoding for Apple Silicon chips only.
+   if (codec == VideoCodec::kHEVC) {
++#if 0
+     if (__builtin_available(macOS 14.0, iOS 17.0, *)) {
+       return true;
+     }
++#endif
+     return false;
+   }
+ #endif  // BUILDFLAG(ENABLE_HEVC_PARSER_AND_HW_DECODER) &&
+         // defined(ARCH_CPU_ARM_FAMILY)
++#if 0
+   if (__builtin_available(macOS LOW_LATENCY_AND_SVC_AVAILABLE_VER, *)) {
+     return codec == VideoCodec::kH264;
+   }
++#endif
+   return false;
+ }
+ 
+@@ -751,6 +757,7 @@ bool VTVideoEncodeAccelerator::CreateCompressionSession(
+   }
+ #endif
+ 
++#if 0
+   if (__builtin_available(macOS LOW_LATENCY_AND_SVC_AVAILABLE_VER, *)) {
+     if (require_low_delay_ && IsSVCSupported(codec)) {
+       encoder_keys.push_back(
+@@ -758,6 +765,7 @@ bool VTVideoEncodeAccelerator::CreateCompressionSession(
+       encoder_values.push_back(kCFBooleanTrue);
+     }
+   }
++#endif
+   base::apple::ScopedCFTypeRef<CFDictionaryRef> encoder_spec =
+       video_toolbox::DictionaryWithKeysAndValues(
+           encoder_keys.data(), encoder_values.data(), encoder_keys.size());
+@@ -870,6 +878,7 @@ bool VTVideoEncodeAccelerator::ConfigureCompressionSession(VideoCodec codec) {
+     return false;
+   }
+ 
++#if 0
+   if (__builtin_available(macOS LOW_LATENCY_AND_SVC_AVAILABLE_VER, *)) {
+     if (!session_property_setter.IsSupported(
+             kVTCompressionPropertyKey_BaseLayerFrameRateFraction)) {
+@@ -884,6 +893,7 @@ bool VTVideoEncodeAccelerator::ConfigureCompressionSession(VideoCodec codec) {
+       return false;
+     }
+   }
++#endif
+ 
+   return true;
+ }
diff --git a/pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-safe-area-insets.patch b/pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-safe-area-insets.patch
new file mode 100644
index 000000000000..a6faa99c28a6
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-safe-area-insets.patch
@@ -0,0 +1,38 @@
+diff --git a/src/3rdparty/chromium/components/remote_cocoa/app_shim/immersive_mode_controller.mm b/src/3rdparty/chromium/components/remote_cocoa/app_shim/immersive_mode_controller.mm
+index 3cff2cbcfab..7be0078c856 100644
+--- a/src/3rdparty/chromium/components/remote_cocoa/app_shim/immersive_mode_controller.mm
++++ b/src/3rdparty/chromium/components/remote_cocoa/app_shim/immersive_mode_controller.mm
+@@ -485,9 +485,11 @@ double ImmersiveModeController::GetOffscreenYOrigin() {
+ 
+   // Make sure to make it past the safe area insets, otherwise some portion
+   // of the window may still be displayed.
++#if 0
+   if (@available(macOS 12.0, *)) {
+     y += browser_window_.screen.safeAreaInsets.top;
+   }
++#endif
+ 
+   return y;
+ }
+diff --git a/src/3rdparty/chromium/ui/views/cocoa/immersive_mode_controller_unittest.mm b/src/3rdparty/chromium/ui/views/cocoa/immersive_mode_controller_unittest.mm
+index d822965b9ba..294dd2d3f7e 100644
+--- a/src/3rdparty/chromium/ui/views/cocoa/immersive_mode_controller_unittest.mm
++++ b/src/3rdparty/chromium/ui/views/cocoa/immersive_mode_controller_unittest.mm
+@@ -226,13 +226,17 @@ TEST_F(CocoaImmersiveModeControllerTest, TitlebarObserver) {
+     [titlebar_container_view
+         setFrame:NSMakeRect(0, kOverlayViewHeight + 1, kOverlayViewWidth,
+                             kOverlayViewHeight)];
++#if 0
+     if (@available(macOS 12.0, *)) {
+       EXPECT_EQ(overlay().frame.origin.y,
+                 browser().screen.frame.size.height +
+                     browser().screen.safeAreaInsets.top);
+     } else {
++#endif
+       EXPECT_EQ(overlay().frame.origin.y, browser().screen.frame.size.height);
++#if 0
+     }
++#endif
+ 
+     // Remove the clip and make sure the overlay window moves back.
+     [titlebar_container_view
diff --git a/pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-stage-manager.patch b/pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-stage-manager.patch
new file mode 100644
index 000000000000..32ae9b0607c9
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/patches/qtwebengine-darwin-no-stage-manager.patch
@@ -0,0 +1,24 @@
+diff --git a/src/3rdparty/chromium/components/remote_cocoa/app_shim/native_widget_ns_window_bridge.mm b/src/3rdparty/chromium/components/remote_cocoa/app_shim/native_widget_ns_window_bridge.mm
+index 7c702f14028..443ba2d4107 100644
+--- a/src/3rdparty/chromium/components/remote_cocoa/app_shim/native_widget_ns_window_bridge.mm
++++ b/src/3rdparty/chromium/components/remote_cocoa/app_shim/native_widget_ns_window_bridge.mm
+@@ -1480,15 +1480,19 @@ void NativeWidgetNSWindowBridge::SetCanAppearInExistingFullscreenSpaces(
+     bool can_appear_in_existing_fullscreen_spaces) {
+   NSWindowCollectionBehavior collectionBehavior = window_.collectionBehavior;
+   if (can_appear_in_existing_fullscreen_spaces) {
++#if 0
+     if (@available(macOS 13.0, *)) {
+       collectionBehavior &= ~NSWindowCollectionBehaviorPrimary;
+     }
++#endif
+     collectionBehavior |= NSWindowCollectionBehaviorFullScreenAuxiliary;
+     collectionBehavior &= ~NSWindowCollectionBehaviorFullScreenPrimary;
+   } else {
++#if 0
+     if (@available(macOS 13.0, *)) {
+       collectionBehavior |= NSWindowCollectionBehaviorPrimary;
+     }
++#endif
+     collectionBehavior |= NSWindowCollectionBehaviorFullScreenPrimary;
+     collectionBehavior &= ~NSWindowCollectionBehaviorFullScreenAuxiliary;
+   }
