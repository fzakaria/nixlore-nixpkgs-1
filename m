From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gkrellm: 2.3.11 -> 2.4.0
Date: Sat, 26 Apr 2025 04:56:52 +0000
Message-ID: <401944.patch.81fb274f29b6@nixpkgs.nixlore.dev>
In-Reply-To: <401944@nixpkgs.nixlore.dev>
References: <401944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401944/commits/81fb274f29b68688b46d0fdf1355d1f8c5c3fb85
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gkrellm/default.nix | 90 ----------------------
 pkgs/by-name/gk/gkrellm/package.nix        | 88 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  4 -
 3 files changed, 88 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/misc/gkrellm/default.nix
 create mode 100644 pkgs/by-name/gk/gkrellm/package.nix

diff --git a/pkgs/applications/misc/gkrellm/default.nix b/pkgs/applications/misc/gkrellm/default.nix
deleted file mode 100644
index d99d9cf44b31..000000000000
--- a/pkgs/applications/misc/gkrellm/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  fetchurl,
-  stdenv,
-  gettext,
-  pkg-config,
-  glib,
-  gtk2,
-  libX11,
-  libSM,
-  libICE,
-  which,
-  IOKit,
-  copyDesktopItems,
-  makeDesktopItem,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gkrellm";
-  version = "2.3.11";
-
-  src = fetchurl {
-    url = "http://gkrellm.srcbox.net/releases/gkrellm-${version}.tar.bz2";
-    sha256 = "01lccz4fga40isv09j8rjgr0qy10rff9vj042n6gi6gdv4z69q0y";
-  };
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    pkg-config
-    which
-    wrapGAppsHook3
-  ];
-  buildInputs = [
-    gettext
-    glib
-    gtk2
-    libX11
-    libSM
-    libICE
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ IOKit ];
-
-  hardeningDisable = [ "format" ];
-
-  # Makefiles are patched to fix references to `/usr/X11R6' and to add
-  # `-lX11' to make sure libX11's store path is in the RPATH.
-  postPatch = ''
-    echo "patching makefiles..."
-    for i in Makefile src/Makefile server/Makefile
-    do
-      sed -i "$i" -e "s|/usr/X11R6|${libX11.dev}|g ; s|-lICE|-lX11 -lICE|g"
-    done
-  '';
-
-  makeFlags = [ "STRIP=-s" ];
-  installFlags = [ "DESTDIR=$(out)" ];
-
-  # This icon is used by the desktop file.
-  postInstall = ''
-    install -Dm444 -T src/icon.xpm $out/share/pixmaps/gkrellm.xpm
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "gkrellm";
-      exec = "gkrellm";
-      icon = "gkrellm";
-      desktopName = "GKrellM";
-      genericName = "System monitor";
-      comment = "The GNU Krell Monitors";
-      categories = [
-        "System"
-        "Monitor"
-      ];
-    })
-  ];
-
-  meta = with lib; {
-    description = "Themeable process stack of system monitors";
-    longDescription = ''
-      GKrellM is a single process stack of system monitors which
-      supports applying themes to match its appearance to your window
-      manager, Gtk, or any other theme.
-    '';
-
-    homepage = "http://gkrellm.srcbox.net";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/gk/gkrellm/package.nix b/pkgs/by-name/gk/gkrellm/package.nix
new file mode 100644
index 000000000000..aada0333d9d8
--- /dev/null
+++ b/pkgs/by-name/gk/gkrellm/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gettext,
+  pkg-config,
+  glib,
+  gtk2,
+  libX11,
+  libSM,
+  libICE,
+  which,
+  copyDesktopItems,
+  makeDesktopItem,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gkrellm";
+  version = "2.4.0";
+
+  src = fetchurl {
+    url = "http://gkrellm.srcbox.net/releases/gkrellm-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-b4NmV2C5Nq1LVfkYKx7HYB+vOKDyXqHkvdyZZQiPAy0=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    pkg-config
+    which
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gettext
+    glib
+    gtk2
+    libX11
+    libSM
+    libICE
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  # Makefiles are patched to fix references to `/usr/X11R6' and to add
+  # `-lX11' to make sure libX11's store path is in the RPATH.
+  postPatch = ''
+    echo "patching makefiles..."
+    for i in Makefile src/Makefile server/Makefile
+    do
+      sed -i "$i" -e "s|/usr/X11R6|${libX11.dev}|g ; s|-lICE|-lX11 -lICE|g"
+    done
+  '';
+
+  makeFlags = [ "STRIP=-s" ];
+
+  installFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX=''"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "gkrellm";
+      exec = "gkrellm";
+      icon = "gkrellm";
+      desktopName = "GKrellM";
+      genericName = "System monitor";
+      comment = "The GNU Krell Monitors";
+      categories = [
+        "System"
+        "Monitor"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Themeable process stack of system monitors";
+    longDescription = ''
+      GKrellM is a single process stack of system monitors which
+      supports applying themes to match its appearance to your window
+      manager, Gtk, or any other theme.
+    '';
+    homepage = "http://gkrellm.srcbox.net";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87e9c90b0156..4ff99b3fe7bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14414,10 +14414,6 @@ with pkgs;
     jdk = jdk.override { enableJavaFX = true; };
   };
 
-  gkrellm = callPackage ../applications/misc/gkrellm {
-    inherit (darwin.apple_sdk.frameworks) IOKit;
-  };
-
   gnunet = callPackage ../applications/networking/p2p/gnunet { };
 
   gnunet-gtk = callPackage ../applications/networking/p2p/gnunet/gtk.nix { };
