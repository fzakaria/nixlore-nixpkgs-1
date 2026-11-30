From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] telegram-desktop: 7.4.4 -> 7.5.3
Date: Mon, 30 Nov 2026 02:27:41 +0000
Message-ID: <595331.patch.8b5eec4a5396@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/8b5eec4a539612caedfab564031016e1e8463c07
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT-6.2-Astra
---
 .../telegram/telegram-desktop/default.nix     |  21 ++-
 ...esktop-darwin-unpinned-widget-helper.patch | 135 ++++++++++++++++++
 .../telegram/telegram-desktop/unwrapped.nix   |  42 +++++-
 3 files changed, 187 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-darwin-unpinned-widget-helper.patch

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 67f074899154..9ac8c84459e1 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -11,9 +11,11 @@
   kimageformats,
   wrapGAppsHook3,
   wrapQtAppsHook,
+  enchant_2,
   geoclue2,
   glib-networking,
   webkitgtk_4_1,
+  libpulseaudio,
   withWebkit ? true,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -42,19 +44,25 @@ stdenv.mkDerivation (finalAttrs: {
     glib-networking
   ];
 
-  qtWrapperArgs = lib.optionals (stdenv.hostPlatform.isLinux && withWebkit) [
+  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
-    (lib.makeLibraryPath [
-      geoclue2
-      webkitgtk_4_1
-    ])
+    (lib.makeLibraryPath (
+      [
+        geoclue2
+        enchant_2
+        libpulseaudio
+      ]
+      ++ lib.optionals withWebkit [
+        webkitgtk_4_1
+      ]
+    ))
   ];
 
   dontUnpack = true;
   dontWrapGApps = true;
-  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+  dontWrapQtApps = true;
 
   installPhase = ''
     runHook preInstall
@@ -71,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
       wrapQtApp "$out/Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS/${finalAttrs.meta.mainProgram}"
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapQtApp "$out/bin/${finalAttrs.meta.mainProgram}"
       substituteInPlace $out/share/dbus-1/services/* \
         --replace-fail "$unwrapped" "$out"
     '';
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-darwin-unpinned-widget-helper.patch b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-darwin-unpinned-widget-helper.patch
new file mode 100644
index 000000000000..99c74450511b
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-darwin-unpinned-widget-helper.patch
@@ -0,0 +1,135 @@
+Skip the widget helper CDHash pin in package-managed macOS builds
+
+Linux turns the build identity check off with widget_helper_pinned OFF
+when DESKTOP_APP_USE_PACKAGED is set and DESKTOP_APP_SPECIAL_TARGET is
+empty. This adds the same switch to the Apple branch. Such builds no
+longer generate widget_helper_identity.h, which needs Apple's
+`codesign --display`. Launch() then starts the helper without the code
+signing requirement check and logs "Tgw: The widget helper is not pinned
+in a package-managed build." before each start.
+
+The helper is still stripped and signed ad hoc with the hardened runtime,
+its identifier and TelegramWidgetHelperDirect.entitlements. Builds with
+the mac or macstore special target and builds against ../Libraries keep
+the pin.
+
+diff --git a/Telegram/cmake/telegram_widget_helper.cmake b/Telegram/cmake/telegram_widget_helper.cmake
+index fa64430..b713316 100644
+--- a/Telegram/cmake/telegram_widget_helper.cmake
++++ b/Telegram/cmake/telegram_widget_helper.cmake
+@@ -187,9 +187,18 @@ elseif (APPLE)
+             VERBATIM
+         )
+     endif()
+-    generate_widget_helper_identity(Telegram TelegramWidgetHelper cdhash
+-        IDENTIFIER ${widget_helper_identifier}
+-        ENTITLEMENTS ${widget_helper_entitlements})
++
++    set(widget_helper_pinned ON)
++    if (DESKTOP_APP_USE_PACKAGED AND NOT DESKTOP_APP_SPECIAL_TARGET)
++        set(widget_helper_pinned OFF)
++    endif()
++    if (widget_helper_pinned)
++        set_property(SOURCE ${src_loc}/platform/mac/widget_helper_mac.mm APPEND PROPERTY COMPILE_DEFINITIONS
++            TDESKTOP_WIDGET_HELPER_PINNED)
++        generate_widget_helper_identity(Telegram TelegramWidgetHelper cdhash
++            IDENTIFIER ${widget_helper_identifier}
++            ENTITLEMENTS ${widget_helper_entitlements})
++    endif()
+     add_dependencies(TelegramWidgetHelper_bundle TelegramWidgetHelper)
+     add_dependencies(Telegram TelegramWidgetHelper_bundle)
+ else()
+diff --git a/Telegram/SourceFiles/platform/mac/widget_helper_mac.mm b/Telegram/SourceFiles/platform/mac/widget_helper_mac.mm
+index 49d0a59..9ced9b4 100644
+--- a/Telegram/SourceFiles/platform/mac/widget_helper_mac.mm
++++ b/Telegram/SourceFiles/platform/mac/widget_helper_mac.mm
+@@ -11,7 +11,9 @@ https://github.com/telegramdesktop/tdesktop/blob/master/LEGAL
+ #include "platform/posix/widget_channel_posix.h"
+ #include "platform/posix/widget_reaping_posix.h"
+ #include "platform/posix/widget_stderr_posix.h"
++#ifdef TDESKTOP_WIDGET_HELPER_PINNED
+ #include "widget_helper_identity.h"
++#endif // TDESKTOP_WIDGET_HELPER_PINNED
+ 
+ #include <QtCore/QCryptographicHash>
+ 
+@@ -36,6 +38,7 @@ constexpr auto kArchitecture = "x86_64";
+ #error "The widget helper starts only arm64 or x86_64 slices."
+ #endif // __arm64__ || __x86_64__
+ 
++#ifdef TDESKTOP_WIDGET_HELPER_PINNED
+ struct CFReleaser {
+ 	void operator()(CFTypeRef value) const;
+ };
+@@ -322,6 +325,7 @@ void CFReleaser::operator()(CFTypeRef value) const {
+ 		&& CFNumberGetValue((CFNumberRef)status, kCFNumberSInt64Type, &value)
+ 		&& !(value & kSecCodeStatusValid);
+ }
++#endif // TDESKTOP_WIDGET_HELPER_PINNED
+ 
+ } // namespace
+ 
+@@ -343,6 +347,7 @@ QByteArray BundledPath(const char *relative) {
+ 	}
+ }
+ 
++#ifdef TDESKTOP_WIDGET_HELPER_PINNED
+ RequirementText HelperRequirementText(
+ 		const QString &identifier,
+ 		const QByteArray &path) {
+@@ -405,6 +410,7 @@ RequirementText HelperRequirementText(
+ 		CFDictionaryGetValue(information.get(), kSecCodeInfoCertificates),
+ 		path);
+ }
++#endif // TDESKTOP_WIDGET_HELPER_PINNED
+ 
+ } // namespace details
+ 
+@@ -535,6 +541,7 @@ constexpr auto kCpuType = cpu_type_t(CPU_TYPE_X86_64);
+ 	return QString();
+ }
+ 
++#ifdef TDESKTOP_WIDGET_HELPER_PINNED
+ [[nodiscard]] QString CheckStarted(
+ 		pid_t pid,
+ 		const Requirement &requirement) {
+@@ -568,6 +575,7 @@ constexpr auto kCpuType = cpu_type_t(CPU_TYPE_X86_64);
+ 		? refused(SecurityError("SecCodeCheckValidity", checked))
+ 		: QString();
+ }
++#endif // TDESKTOP_WIDGET_HELPER_PINNED
+ 
+ [[nodiscard]] QString Abandon(pid_t pid, const QString &error) {
+ 	const auto cleanup = CompleteChild(pid, 0, kAbandonWait);
+@@ -626,6 +634,7 @@ Launched Launch(const QStringList &arguments) {
+ 	if (!prepared.isEmpty()) {
+ 		return { .error = std::move(prepared) };
+ 	}
++#ifdef TDESKTOP_WIDGET_HELPER_PINNED
+ 	auto text = details::HelperRequirementText(
+ 		QString::fromLatin1(details::kIdentifier),
+ 		path);
+@@ -636,6 +645,10 @@ Launched Launch(const QStringList &arguments) {
+ 	if (!requirement.error.isEmpty()) {
+ 		return { .error = std::move(requirement.error) };
+ 	}
++#else // TDESKTOP_WIDGET_HELPER_PINNED
++	LOG(("Tgw: The widget helper is not pinned "
++		"in a package-managed build."));
++#endif // TDESKTOP_WIDGET_HELPER_PINNED
+ 
+ 	auto token = QByteArray::number(kChannelDescriptor);
+ 	auto encoded = std::vector<QByteArray>();
+@@ -678,10 +691,12 @@ Launched Launch(const QStringList &arguments) {
+ 		return { .error = SystemError("posix_spawn", error) };
+ 	}
+ 	const auto child = *pid;
++#ifdef TDESKTOP_WIDGET_HELPER_PINNED
+ 	const auto refused = CheckStarted(child, requirement);
+ 	if (!refused.isEmpty()) {
+ 		return { .error = Abandon(child, refused) };
+ 	}
++#endif // TDESKTOP_WIDGET_HELPER_PINNED
+ 	const auto resumeError = (kill(child, SIGCONT) == 0) ? 0 : errno;
+ 	if (resumeError) {
+ 		return { .error = Abandon(child, SystemError("kill", resumeError)) };
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 8040a301cf3e..32d20e4687f6 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -3,6 +3,9 @@
   stdenv,
   fetchFromGitHub,
   callPackage,
+  rustPlatform,
+  cargo,
+  rustc,
   pkg-config,
   cmake,
   ninja,
@@ -27,9 +30,13 @@
   rnnoise,
   microsoft-gsl,
   boost,
-  ada,
   pango,
+  libpulseaudio,
   tlottie,
+  tinyasr,
+  tinylid,
+  tmath,
+  tmarkdown,
   libfido2,
   libavif,
   libheif,
@@ -38,6 +45,7 @@
   wallet-engine,
   apple-sdk_15,
   swift,
+  darwin,
   nix-update-script,
 }:
 
@@ -50,14 +58,30 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
-  version = "7.4.4";
+  version = "7.5.3";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-qZx3zNIc1sehz1zi4lnDHB/9rO8SJ3Ovjhog2aXTbgg=";
+    hash = "sha256-/Kc6dHcjPkqWPBQZXca78bcSANC2BXY+Jcw3/pM4H9M=";
+  };
+
+  patches = [
+    ./telegram-desktop-darwin-unpinned-widget-helper.patch
+  ];
+
+  cargoRoot = "Telegram/ThirdParty/twidget/rust";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-NAjFvRuwebJ3sWVNhnEfyzBa3i8MTFG3lHJ7f3Keqb4=";
   };
 
   postPatch = ''
@@ -68,6 +92,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
     cmake
     ninja
     python3
@@ -78,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     swift
+    darwin.sigtool
   ];
 
   buildInputs = [
@@ -94,10 +122,13 @@ stdenv.mkDerivation (finalAttrs: {
     tg_owt
     microsoft-gsl
     boost
-    ada
     libfido2
     (tdlib.override { tde2eOnly = true; })
     tlottie
+    tinyasr
+    tinylid
+    tmath
+    tmarkdown
     wallet-engine
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -106,6 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
     kcoreaddons
     hunspell
     pango
+    libpulseaudio
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     apple-sdk_15
@@ -148,7 +180,7 @@ stdenv.mkDerivation (finalAttrs: {
       the MTProto secure protocol.
     '';
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     homepage = "https://desktop.telegram.org/";
     changelog = "https://github.com/telegramdesktop/tdesktop/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ nickcao ];
