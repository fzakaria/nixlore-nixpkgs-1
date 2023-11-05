From: "Quantenzitrone" <quantenzitrone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] polybar: 3.6.3 -> 3.7.0
Date: Sun, 05 Nov 2023 23:37:36 +0000
Message-ID: <265751.patch.c40ef72059c9@nixpkgs.nixlore.dev>
In-Reply-To: <265751@nixpkgs.nixlore.dev>
References: <265751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265751/commits/c40ef72059c98667001326f3a5c82d84ff2a7a52
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polybar/default.nix    | 116 ------------------
 .../misc/polybar/remove-hardcoded-etc.diff    |  13 --
 pkgs/by-name/po/polybar/package.nix           | 116 ++++++++++++++++++
 .../po/polybar/remove-hardcoded-etc.diff      |  13 ++
 pkgs/top-level/all-packages.nix               |   4 +-
 5 files changed, 130 insertions(+), 132 deletions(-)
 delete mode 100644 pkgs/applications/misc/polybar/default.nix
 delete mode 100644 pkgs/applications/misc/polybar/remove-hardcoded-etc.diff
 create mode 100644 pkgs/by-name/po/polybar/package.nix
 create mode 100644 pkgs/by-name/po/polybar/remove-hardcoded-etc.diff

diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
deleted file mode 100644
index 9ecced78440b..000000000000
--- a/pkgs/applications/misc/polybar/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{ config
-, cairo
-, cmake
-, fetchFromGitHub
-, libuv
-, libXdmcp
-, libpthreadstubs
-, libxcb
-, pcre
-, pkg-config
-, python3
-, python3Packages # sphinx-build
-, lib
-, stdenv
-, xcbproto
-, xcbutil
-, xcbutilcursor
-, xcbutilimage
-, xcbutilrenderutil
-, xcbutilwm
-, xcbutilxrm
-, makeWrapper
-, removeReferencesTo
-, alsa-lib
-, curl
-, libmpdclient
-, libpulseaudio
-, wirelesstools
-, libnl
-, i3
-, jsoncpp
-
-  # override the variables ending in 'Support' to enable or disable modules
-, alsaSupport ? true
-, githubSupport ? false
-, mpdSupport ? false
-, pulseSupport ? config.pulseaudio or false
-, iwSupport ? false
-, nlSupport ? true
-, i3Support ? false
-}:
-
-stdenv.mkDerivation rec {
-  pname = "polybar";
-  version = "3.6.3";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = version;
-    hash = "sha256-FKkPSAEMzptnjJq3xTk+fpD8XjASQ3smX5imstDyLNE=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    python3Packages.sphinx
-    removeReferencesTo
-  ] ++ lib.optional i3Support makeWrapper;
-
-  buildInputs = [
-    cairo
-    libuv
-    libXdmcp
-    libpthreadstubs
-    libxcb
-    pcre
-    python3
-    xcbproto
-    xcbutil
-    xcbutilcursor
-    xcbutilimage
-    xcbutilrenderutil
-    xcbutilwm
-    xcbutilxrm
-  ] ++ lib.optional alsaSupport alsa-lib
-  ++ lib.optional githubSupport curl
-  ++ lib.optional mpdSupport libmpdclient
-  ++ lib.optional pulseSupport libpulseaudio
-  ++ lib.optional iwSupport wirelesstools
-  ++ lib.optional nlSupport libnl
-  ++ lib.optionals i3Support [ jsoncpp i3 ];
-
-  patches = [ ./remove-hardcoded-etc.diff ];
-
-  # Replace hardcoded /etc when copying and reading the default config.
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace "/etc" $out
-    substituteAllInPlace src/utils/file.cpp
-  '';
-
-  postInstall =
-    lib.optionalString i3Support ''
-      wrapProgram $out/bin/polybar \
-        --prefix PATH : "${i3}/bin"
-    '';
-
-  postFixup = ''
-    remove-references-to -t ${stdenv.cc} $out/bin/polybar
-  '';
-
-  meta = with lib; {
-    homepage = "https://polybar.github.io/";
-    changelog = "https://github.com/polybar/polybar/releases/tag/${version}";
-    description = "A fast and easy-to-use tool for creating status bars";
-    longDescription = ''
-      Polybar aims to help users build beautiful and highly customizable
-      status bars for their desktop environment, without the need of
-      having a black belt in shell scripting.
-    '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ afldcr Br1ght0ne fortuneteller2k ckie ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/misc/polybar/remove-hardcoded-etc.diff b/pkgs/applications/misc/polybar/remove-hardcoded-etc.diff
deleted file mode 100644
index d0c6db8b6b0a..000000000000
--- a/pkgs/applications/misc/polybar/remove-hardcoded-etc.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/utils/file.cpp b/src/utils/file.cpp
-index 9511ad61..d3d82b99 100644
---- a/src/utils/file.cpp
-+++ b/src/utils/file.cpp
-@@ -322,7 +322,7 @@ namespace file_util {
-       possible_paths.push_back(xdg_config_dir + suffix + ".ini");
-     }
- 
--    possible_paths.push_back("/etc" + suffix + ".ini");
-+    possible_paths.push_back("@out@" + suffix + ".ini");
- 
-     for (const string& p : possible_paths) {
-       if (exists(p)) {
diff --git a/pkgs/by-name/po/polybar/package.nix b/pkgs/by-name/po/polybar/package.nix
new file mode 100644
index 000000000000..67b05b8f4b67
--- /dev/null
+++ b/pkgs/by-name/po/polybar/package.nix
@@ -0,0 +1,116 @@
+{ config
+, cairo
+, cmake
+, fetchFromGitHub
+, libuv
+, libXdmcp
+, libpthreadstubs
+, libxcb
+, pcre
+, pkg-config
+, python3
+, python3Packages # sphinx-build
+, lib
+, stdenv
+, xcbproto
+, xcbutil
+, xcbutilcursor
+, xcbutilimage
+, xcbutilrenderutil
+, xcbutilwm
+, xcbutilxrm
+, makeWrapper
+, removeReferencesTo
+, alsa-lib
+, curl
+, libmpdclient
+, libpulseaudio
+, wirelesstools
+, libnl
+, i3
+, jsoncpp
+
+  # override the variables ending in 'Support' to enable or disable modules
+, alsaSupport ? true
+, githubSupport ? false
+, mpdSupport ? false
+, pulseSupport ? config.pulseaudio or false
+, iwSupport ? false
+, nlSupport ? true
+, i3Support ? false
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "polybar";
+  version = "3.7.0";
+
+  src = fetchFromGitHub {
+    owner = "polybar";
+    repo = "polybar";
+    rev = finalAttrs.version;
+    hash = "sha256-Z1rL9WvEZHr5M03s9KCJ6O6rNuaK7PpwUDaatYuCocI=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3Packages.sphinx
+    removeReferencesTo
+  ] ++ lib.optional i3Support makeWrapper;
+
+  buildInputs = [
+    cairo
+    libuv
+    libXdmcp
+    libpthreadstubs
+    libxcb
+    pcre
+    python3
+    xcbproto
+    xcbutil
+    xcbutilcursor
+    xcbutilimage
+    xcbutilrenderutil
+    xcbutilwm
+    xcbutilxrm
+  ] ++ lib.optional alsaSupport alsa-lib
+  ++ lib.optional githubSupport curl
+  ++ lib.optional mpdSupport libmpdclient
+  ++ lib.optional pulseSupport libpulseaudio
+  ++ lib.optional iwSupport wirelesstools
+  ++ lib.optional nlSupport libnl
+  ++ lib.optionals i3Support [ jsoncpp i3 ];
+
+  patches = [ ./remove-hardcoded-etc.diff ];
+
+  # Replace hardcoded /etc when copying and reading the default config.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace "/etc" $out
+    substituteAllInPlace src/utils/file.cpp
+  '';
+
+  postInstall =
+    lib.optionalString i3Support ''
+      wrapProgram $out/bin/polybar \
+        --prefix PATH : "${i3}/bin"
+    '';
+
+  postFixup = ''
+    remove-references-to -t ${stdenv.cc} $out/bin/polybar
+  '';
+
+  meta = with lib; {
+    homepage = "https://polybar.github.io/";
+    changelog = "https://github.com/polybar/polybar/releases/tag/${version}";
+    description = "A fast and easy-to-use tool for creating status bars";
+    longDescription = ''
+      Polybar aims to help users build beautiful and highly customizable
+      status bars for their desktop environment, without the need of
+      having a black belt in shell scripting.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ afldcr Br1ght0ne fortuneteller2k ckie ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/po/polybar/remove-hardcoded-etc.diff b/pkgs/by-name/po/polybar/remove-hardcoded-etc.diff
new file mode 100644
index 000000000000..d0c6db8b6b0a
--- /dev/null
+++ b/pkgs/by-name/po/polybar/remove-hardcoded-etc.diff
@@ -0,0 +1,13 @@
+diff --git a/src/utils/file.cpp b/src/utils/file.cpp
+index 9511ad61..d3d82b99 100644
+--- a/src/utils/file.cpp
++++ b/src/utils/file.cpp
+@@ -322,7 +322,7 @@ namespace file_util {
+       possible_paths.push_back(xdg_config_dir + suffix + ".ini");
+     }
+ 
+-    possible_paths.push_back("/etc" + suffix + ".ini");
++    possible_paths.push_back("@out@" + suffix + ".ini");
+ 
+     for (const string& p : possible_paths) {
+       if (exists(p)) {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ea92e283ab6..cd481119ce92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34171,9 +34171,7 @@ with pkgs;
 
   pnglatex = with python3Packages; toPythonApplication pnglatex;
 
-  polybar = callPackage ../applications/misc/polybar { };
-
-  polybarFull = callPackage ../applications/misc/polybar {
+  polybarFull = polybar.override {
     alsaSupport = true;
     githubSupport = true;
     mpdSupport = true;
