From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] buildMozillaMach: rename and clarify `drmSupport` flag
Date: Thu, 27 Feb 2025 23:46:42 +0000
Message-ID: <385672.patch.4b75100aa29f@nixpkgs.nixlore.dev>
In-Reply-To: <385672@nixpkgs.nixlore.dev>
References: <385672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385672/commits/4b75100aa29f283029ee2cc4a594fd352688d68a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/common.nix           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 8417fb9ddbb8..6fc0f908cb61 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -131,14 +131,13 @@ in
 , enableGoogleAPI ? enableLocation
 , enableMLSAPI ? enableLocation
 
-# digital rights managemewnt
+# DRM / Encrypted Media Extensions
 
-# This flag controls whether Firefox will show the nagbar, that allows
-# users at runtime the choice to enable Widevine CDM support when a site
-# requests it.
+# Build time toggle to control whether the DRM nagbar will appear
+# (browser.eme.ui.enabled), when sites require it to playback media.
 # Controlling the nagbar and widevine CDM at runtime is possible by setting
 # `browser.eme.ui.enabled` and `media.gmp-widevinecdm.enabled` accordingly
-, drmSupport ? true
+, enableEMENagbar ? true
 
 # As stated by Sylvestre Ledru (@sylvestre) on Nov 22, 2017 at
 # https://github.com/NixOS/nixpkgs/issues/31843#issuecomment-346372756 we
@@ -168,6 +167,7 @@ assert enableElfhack -> isElfhackPlatform stdenv;
 
 # removed in 25.05
 assert attrs ? privacySupport -> throw "${pname}: The privacySupport option has been replaced and split into `enableDataReporting`, `enableLocation` and `enableWebRTC`.";
+assert attrs ? drmSupport -> throw "${pname}: The `drmSupport` attribute has been renamed to `enableEMENagbar` to better reflect its purpose.";
 
 let
   # Don't use official branding with these features disabled
@@ -434,7 +434,7 @@ buildStdenv.mkDerivation {
      "--enable-linker=lld"
   ]
   ++ lib.optional (isElfhackPlatform stdenv) (enableFeature enableElfhack "elf-hack")
-  ++ lib.optional (!drmSupport) "--disable-eme"
+  ++ lib.optional (!enableEMENagbar) "--disable-eme"
   ++ lib.optional enableAddonSideload "--allow-addon-sideload"
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     # MacOS builds use bundled versions of libraries: https://bugzilla.mozilla.org/show_bug.cgi?id=1776255
