From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uxplay: migrate to pkgs/by-name and other enhancements
Date: Mon, 13 May 2024 03:50:09 +0000
Message-ID: <311253.patch.9236e8ff31d2@nixpkgs.nixlore.dev>
In-Reply-To: <311253@nixpkgs.nixlore.dev>
References: <311253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311253/commits/9236e8ff31d28733077cb36a895e94e4fd217d67
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Format using nixfmt-rfc-style
- Add passthru.updateScript
- Add meta.changelog
---
 pkgs/by-name/ux/uxplay/package.nix | 63 ++++++++++++++++++++++++++++++
 pkgs/servers/uxplay/default.nix    | 58 ---------------------------
 pkgs/top-level/all-packages.nix    |  2 -
 3 files changed, 63 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/ux/uxplay/package.nix
 delete mode 100644 pkgs/servers/uxplay/default.nix

diff --git a/pkgs/by-name/ux/uxplay/package.nix b/pkgs/by-name/ux/uxplay/package.nix
new file mode 100644
index 000000000000..53c2c76f5ab5
--- /dev/null
+++ b/pkgs/by-name/ux/uxplay/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  openssl,
+  libplist,
+  pkg-config,
+  wrapGAppsHook3,
+  avahi,
+  avahi-compat,
+  gst_all_1,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "uxplay";
+  version = "1.68.3";
+
+  src = fetchFromGitHub {
+    owner = "FDH2";
+    repo = "UxPlay";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Ev+VXI37zLRQ3yqllJVo1JZK/U82HeB65Hi9+c0O8Ks=";
+  };
+
+  postPatch = ''
+    substituteInPlace lib/CMakeLists.txt \
+      --replace ".a" "${stdenv.hostPlatform.extensions.sharedLibrary}"
+    sed -i '/PKG_CONFIG_EXECUTABLE/d' renderers/CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    openssl
+    libplist
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    avahi
+    avahi-compat
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-libav
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/FDH2/UxPlay/releases/tag/v${finalAttrs.version}";
+    description = "AirPlay Unix mirroring server";
+    homepage = "https://github.com/FDH2/UxPlay";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "uxplay";
+    maintainers = [ lib.maintainers.azuwis ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/uxplay/default.nix b/pkgs/servers/uxplay/default.nix
deleted file mode 100644
index 34c0a59e84ad..000000000000
--- a/pkgs/servers/uxplay/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, openssl
-, libplist
-, pkg-config
-, wrapGAppsHook3
-, avahi
-, avahi-compat
-, gst_all_1
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "uxplay";
-  version = "1.68.3";
-
-  src = fetchFromGitHub {
-    owner = "FDH2";
-    repo = "UxPlay";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Ev+VXI37zLRQ3yqllJVo1JZK/U82HeB65Hi9+c0O8Ks=";
-  };
-
-  postPatch = ''
-    substituteInPlace lib/CMakeLists.txt \
-      --replace ".a" "${stdenv.hostPlatform.extensions.sharedLibrary}"
-    sed -i '/PKG_CONFIG_EXECUTABLE/d' renderers/CMakeLists.txt
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    openssl
-    libplist
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    avahi
-    avahi-compat
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-libav
-  ];
-
-  meta = {
-    description = "AirPlay Unix mirroring server";
-    homepage = "https://github.com/FDH2/UxPlay";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.azuwis ];
-    platforms = lib.platforms.unix;
-    mainProgram = "uxplay";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f133b168a9f..afcb37792853 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26691,8 +26691,6 @@ with pkgs;
 
   urserver = callPackage ../servers/urserver { };
 
-  uxplay = callPackage ../servers/uxplay { };
-
   vouch-proxy = callPackage ../servers/vouch-proxy { };
 
   virtiofsd = callPackage ../servers/misc/virtiofsd { };
