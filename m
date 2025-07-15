From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] qt6.qtwebengine: fix build for gcc
Date: Tue, 15 Jul 2025 10:59:24 +0000
Message-ID: <425387.patch.1eb413049476@nixpkgs.nixlore.dev>
In-Reply-To: <425387@nixpkgs.nixlore.dev>
References: <425387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425387/commits/1eb4130494764f27ca0deaabb68d1325ebf09398
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qt-6/modules/qtwebengine/default.nix      | 46 +++++++++----------
 1 file changed, 22 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 44ab5d63eb45..930d76b21280 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -101,30 +101,28 @@ qtModule {
   # which cannot be set at the same time as -Wformat-security
   hardeningDisable = [ "format" ];
 
-  patches =
-    [
-      # Don't assume /usr/share/X11, and also respect the XKB_CONFIG_ROOT
-      # environment variable, since NixOS relies on it working.
-      # See https://github.com/NixOS/nixpkgs/issues/226484 for more context.
-      ./xkb-includes.patch
-
-      ./link-pulseaudio.patch
-
-      # Override locales install path so they go to QtWebEngine's $out
-      ./locales-path.patch
-
-      # Reproducibility QTBUG-136068
-      ./gn-object-sorted.patch
-    ]
-    ++ lib.optionals stdenv.cc.isClang [
-      # https://chromium-review.googlesource.com/c/chromium/src/+/6445471
-      (fetchpatch2 {
-        url = "https://github.com/chromium/chromium/commit/f8f21fb4aa01f75acbb12abf5ea8c263c6817141.patch?full_index=1";
-        stripLen = 1;
-        extraPrefix = "src/3rdparty/chromium/";
-        hash = "sha256-wcby9uD8xb4re9+s+rdl1hcpxDcHxuI68vUNAC7Baas=";
-      })
-    ];
+  patches = [
+    # Don't assume /usr/share/X11, and also respect the XKB_CONFIG_ROOT
+    # environment variable, since NixOS relies on it working.
+    # See https://github.com/NixOS/nixpkgs/issues/226484 for more context.
+    ./xkb-includes.patch
+
+    ./link-pulseaudio.patch
+
+    # Override locales install path so they go to QtWebEngine's $out
+    ./locales-path.patch
+
+    # Reproducibility QTBUG-136068
+    ./gn-object-sorted.patch
+
+    # https://chromium-review.googlesource.com/c/chromium/src/+/6445471
+    (fetchpatch2 {
+      url = "https://github.com/chromium/chromium/commit/f8f21fb4aa01f75acbb12abf5ea8c263c6817141.patch?full_index=1";
+      stripLen = 1;
+      extraPrefix = "src/3rdparty/chromium/";
+      hash = "sha256-wcby9uD8xb4re9+s+rdl1hcpxDcHxuI68vUNAC7Baas=";
+    })
+  ];
 
   postPatch =
     ''
