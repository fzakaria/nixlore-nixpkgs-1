From: "Eden Krasnopolsky" <35879078+edenkras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] added rofi-blocks package
Date: Wed, 22 Nov 2023 00:02:07 +0000
Message-ID: <269086.patch.0e02d7abda2b@nixpkgs.nixlore.dev>
In-Reply-To: <269086@nixpkgs.nixlore.dev>
References: <269086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269086/commits/0e02d7abda2b9a514b0a3ebc1b7647f2479d6ab5
X-GitHub-Login: edenkras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../0001-Patch-plugindir-to-output.patch      | 13 ++++++
 .../applications/misc/rofi-blocks/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 62 insertions(+)
 create mode 100644 pkgs/applications/misc/rofi-blocks/0001-Patch-plugindir-to-output.patch
 create mode 100644 pkgs/applications/misc/rofi-blocks/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 921a34671df0..0949c804c84a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5029,6 +5029,12 @@
     githubId = 2746374;
     name = "edeneast";
   };
+  edenkras = {
+    email = "edenkras@gmail.com";
+    github = "edenkras";
+    githubId = 35879078;
+    name = "Eden Kras";
+  };
   ederoyd46 = {
     email = "matt@ederoyd.co.uk";
     github = "ederoyd46";
diff --git a/pkgs/applications/misc/rofi-blocks/0001-Patch-plugindir-to-output.patch b/pkgs/applications/misc/rofi-blocks/0001-Patch-plugindir-to-output.patch
new file mode 100644
index 000000000000..66ce0c4b5ccb
--- /dev/null
+++ b/pkgs/applications/misc/rofi-blocks/0001-Patch-plugindir-to-output.patch
@@ -0,0 +1,13 @@
+diff --git a/configure.ac b/configure.ac
+index 1ca2cc6..078001b 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -57,7 +57,7 @@ PKG_CHECK_MODULES([glib],     [glib-2.0 >= 2.40 gio-unix-2.0 gmodule-2.0 json-gl
+ PKG_CHECK_MODULES([cairo],    [cairo])
+ PKG_CHECK_MODULES([rofi],     [rofi])
+
+-[rofi_PLUGIN_INSTALL_DIR]="`$PKG_CONFIG --variable=pluginsdir rofi`"
++[rofi_PLUGIN_INSTALL_DIR]="`echo $out/lib/rofi`"
+ AC_SUBST([rofi_PLUGIN_INSTALL_DIR])
+
+ LT_INIT([disable-static])
\ No newline at end of file
diff --git a/pkgs/applications/misc/rofi-blocks/default.nix b/pkgs/applications/misc/rofi-blocks/default.nix
new file mode 100644
index 000000000000..ea1c78ed49d9
--- /dev/null
+++ b/pkgs/applications/misc/rofi-blocks/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, cairo
+, json-glib
+, pkg-config
+, rofi-unwrapped
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rofi-blocks";
+  version = "unstable-2023-10-27";
+
+  src = fetchFromGitHub {
+    owner = "OmarCastro";
+    repo = "rofi-blocks";
+    rev = "0a2ba561aa9a31586c0bc8203f8836a18a1f664e";
+    sha256 = "sha256-U955hzd55xiV5XdQ18iUIwNLn2JrvuHsItgUSf6ww58=";
+  };
+
+  patches = [
+    ./0001-Patch-plugindir-to-output.patch
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    cairo
+    rofi-unwrapped
+    json-glib
+  ];
+
+  meta = with lib; {
+    description = "Rofi modi that allows controlling rofi content through communication with an external program";
+    homepage = "https://github.com/OmarCastro/rofi-blocks";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ edenkras ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23fa2b4b2440..e8eb60a30108 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33915,6 +33915,8 @@ with pkgs;
 
   rofi-top = callPackage ../applications/misc/rofi-top { };
 
+  rofi-blocks = callPackage ../applications/misc/rofi-blocks { };
+
   rofi-vpn = callPackage ../applications/networking/rofi-vpn { };
 
   seamly2d = libsForQt5.callPackage ../applications/graphics/seamly2d { };
