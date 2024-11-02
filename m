From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kotatogram-desktop: remove macos-opengl.patch
Date: Sat, 02 Nov 2024 22:01:17 +0000
Message-ID: <353228.patch.503038867e96@nixpkgs.nixlore.dev>
In-Reply-To: <353228@nixpkgs.nixlore.dev>
References: <353228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353228/commits/503038867e968b87da255d6c348c535701739c9c
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be no need in it since the package has switched to Qt 5
---
 .../telegram/kotatogram-desktop/default.nix   |  1 -
 .../kotatogram-desktop/macos-opengl.patch     | 66 -------------------
 2 files changed, 67 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/macos-opengl.patch

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index 8b0e8c386c9f..689e8d6fd12e 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -41,7 +41,6 @@
   };
 
   patches = [
-    ./macos-opengl.patch
     ./macos-qt5.patch
     (fetchpatch {
       url = "https://gitlab.com/mnauw/cppgir/-/commit/c8bb1c6017a6f7f2e47bd10543aea6b3ec69a966.patch";
diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/macos-opengl.patch b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/macos-opengl.patch
deleted file mode 100644
index e81bd53b440c..000000000000
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/macos-opengl.patch
+++ /dev/null
@@ -1,66 +0,0 @@
-diff --git a/Telegram/SourceFiles/media/view/media_view_pip.cpp b/Telegram/SourceFiles/media/view/media_view_pip.cpp
-index 655e7cf410..c356acbffe 100644
---- a/Telegram/SourceFiles/media/view/media_view_pip.cpp
-+++ b/Telegram/SourceFiles/media/view/media_view_pip.cpp
-@@ -1333,7 +1333,7 @@ void Pip::setupStreaming() {
- Ui::GL::ChosenRenderer Pip::chooseRenderer(
- 		Ui::GL::Capabilities capabilities) {
- 	const auto use = Platform::IsMac()
--		? true
-+		? false
- 		: capabilities.transparency;
- 	LOG(("OpenGL: %1 (PipPanel)").arg(Logs::b(use)));
- 	if (use) {
-Submodule Telegram/lib_ui contains modified content
-diff --git a/Telegram/lib_ui/ui/gl/gl_detection.cpp b/Telegram/lib_ui/ui/gl/gl_detection.cpp
-index 150eb8b..c7ce9f9 100644
---- a/Telegram/lib_ui/ui/gl/gl_detection.cpp
-+++ b/Telegram/lib_ui/ui/gl/gl_detection.cpp
-@@ -236,7 +236,7 @@ Capabilities CheckCapabilities(QWidget *widget, bool avoidWidgetCreation) {
- 
- Backend ChooseBackendDefault(Capabilities capabilities) {
- 	const auto use = ::Platform::IsMac()
--		? true
-+		? false
- 		: ::Platform::IsWindows()
- 		? capabilities.supported
- 		: capabilities.transparency;
-diff --git a/Telegram/lib_ui/ui/platform/mac/ui_window_mac.mm b/Telegram/lib_ui/ui/platform/mac/ui_window_mac.mm
-index 7b29363..22c4fb3 100644
---- a/Telegram/lib_ui/ui/platform/mac/ui_window_mac.mm
-+++ b/Telegram/lib_ui/ui/platform/mac/ui_window_mac.mm
-@@ -16,7 +16,6 @@
- #include <QtCore/QAbstractNativeEventFilter>
- #include <QtGui/QWindow>
- #include <QtGui/QtEvents>
--#include <QOpenGLWidget>
- #include <Cocoa/Cocoa.h>
- 
- @interface WindowObserver : NSObject {
-@@ -138,7 +137,6 @@ public:
- 
- private:
- 	void init();
--	void initOpenGL();
- 	void resolveWeakPointers();
- 	void revalidateWeakPointers() const;
- 	void initCustomTitle();
-@@ -272,10 +270,6 @@ void WindowHelper::Private::enforceStyle() {
- 	}
- }
- 
--void WindowHelper::Private::initOpenGL() {
--	auto forceOpenGL = std::make_unique<QOpenGLWidget>(_owner->window());
--}
--
- void WindowHelper::Private::resolveWeakPointers() {
- 	if (!_owner->window()->winId()) {
- 		_owner->window()->createWinId();
-@@ -338,7 +332,6 @@ void WindowHelper::Private::initCustomTitle() {
- }
- 
- void WindowHelper::Private::init() {
--	initOpenGL();
- 	resolveWeakPointers();
- 	initCustomTitle();
- }
