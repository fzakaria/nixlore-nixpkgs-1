From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] obconf: move to by-name
Date: Mon, 15 Jul 2024 13:39:02 +0000
Message-ID: <327372.patch.d423a6a01839@nixpkgs.nixlore.dev>
In-Reply-To: <327372@nixpkgs.nixlore.dev>
References: <327372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327372/commits/d423a6a01839cbd07c40bd63a5ea332852f24bb1
X-GitHub-Login: mindstorms6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obconf/package.nix | 54 ++++++++++++++++++++++++++++++
 pkgs/tools/X11/obconf/default.nix  | 54 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 54 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/ob/obconf/package.nix
 delete mode 100644 pkgs/tools/X11/obconf/default.nix

diff --git a/pkgs/by-name/ob/obconf/package.nix b/pkgs/by-name/ob/obconf/package.nix
new file mode 100644
index 000000000000..9b233017b4ea
--- /dev/null
+++ b/pkgs/by-name/ob/obconf/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  autoreconfHook,
+  pkg-config,
+  wrapGAppsHook3,
+  gtk3,
+  imlib2,
+  libSM,
+  libstartup_notification,
+  libxml2,
+  openbox,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obconf";
+  version = "unstable-2015-02-13";
+
+  src = fetchgit {
+    url = "git://git.openbox.org/dana/obconf";
+    rev = "63ec47c5e295ad4f09d1df6d92afb7e10c3fec39";
+    hash = "sha256-qwm66VA/ueRMFtSUcrmuObNkz+KYgWRnmR7TnQwpxiE=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    imlib2
+    libSM
+    libstartup_notification
+    libxml2
+    openbox
+  ];
+
+  postPatch = ''
+    substituteInPlace configure.ac --replace 2.0.4 ${finalAttrs.version}
+  '';
+
+  meta = {
+    description = "GUI configuration tool for openbox";
+    homepage = "http://openbox.org/wiki/ObConf";
+    changelog = "http://openbox.org/wiki/ObConf:Changelog";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.sfrijters ];
+    platforms = lib.platforms.linux;
+    mainProgram = "obconf";
+  };
+})
diff --git a/pkgs/tools/X11/obconf/default.nix b/pkgs/tools/X11/obconf/default.nix
deleted file mode 100644
index 9b233017b4ea..000000000000
--- a/pkgs/tools/X11/obconf/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  autoreconfHook,
-  pkg-config,
-  wrapGAppsHook3,
-  gtk3,
-  imlib2,
-  libSM,
-  libstartup_notification,
-  libxml2,
-  openbox,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obconf";
-  version = "unstable-2015-02-13";
-
-  src = fetchgit {
-    url = "git://git.openbox.org/dana/obconf";
-    rev = "63ec47c5e295ad4f09d1df6d92afb7e10c3fec39";
-    hash = "sha256-qwm66VA/ueRMFtSUcrmuObNkz+KYgWRnmR7TnQwpxiE=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    imlib2
-    libSM
-    libstartup_notification
-    libxml2
-    openbox
-  ];
-
-  postPatch = ''
-    substituteInPlace configure.ac --replace 2.0.4 ${finalAttrs.version}
-  '';
-
-  meta = {
-    description = "GUI configuration tool for openbox";
-    homepage = "http://openbox.org/wiki/ObConf";
-    changelog = "http://openbox.org/wiki/ObConf:Changelog";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.sfrijters ];
-    platforms = lib.platforms.linux;
-    mainProgram = "obconf";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 384d75d0214a..bc3b24d45590 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33021,8 +33021,6 @@ with pkgs;
 
   nvpy = callPackage ../applications/editors/nvpy { };
 
-  obconf = callPackage ../tools/X11/obconf { };
-
   gnome-obfuscate = callPackage ../applications/graphics/gnome-obfuscate {
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
