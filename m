From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/93] vinagre: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:13:59 +0000
Message-ID: <333917.patch.885eab59d568@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/885eab59d568b88f8a018fe496f41ee6897e0c51
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinagre/package.nix          | 70 +++++++++++++++++++
 pkgs/desktops/gnome/apps/vinagre/default.nix | 73 --------------------
 pkgs/desktops/gnome/default.nix              |  5 +-
 3 files changed, 71 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/vi/vinagre/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/vinagre/default.nix

diff --git a/pkgs/by-name/vi/vinagre/package.nix b/pkgs/by-name/vi/vinagre/package.nix
new file mode 100644
index 000000000000..23c5cf647554
--- /dev/null
+++ b/pkgs/by-name/vi/vinagre/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  gtk3,
+  gnome,
+  adwaita-icon-theme,
+  vte,
+  libxml2,
+  gtk-vnc,
+  intltool,
+  libsecret,
+  itstool,
+  wrapGAppsHook3,
+  librsvg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vinagre";
+  version = "3.22.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/vinagre/${lib.versions.majorMinor version}/vinagre-${version}.tar.xz";
+    sha256 = "cd1cdbacca25c8d1debf847455155ee798c3e67a20903df8b228d4ece5505e82";
+  };
+
+  patches = [
+    # Pull fix pending upstream inclusion for -fno-common toolchain support:
+    #   https://gitlab.gnome.org/Archive/vinagre/-/merge_requests/8
+    (fetchpatch {
+      name = "fno-common.patch";
+      url = "https://gitlab.gnome.org/Archive/vinagre/-/commit/c51662cf4338516773d64776c3c92796917ff2bd.diff";
+      sha256 = "0zn8cd93hjdz6rw2d7gfl1ghzkc9h0x40k9l0jx3n5qfwdq4sir8";
+    })
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    itstool
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    vte
+    libxml2
+    gtk-vnc
+    libsecret
+    adwaita-icon-theme
+    librsvg
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-format-nonliteral";
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "vinagre"; };
+  };
+
+  meta = with lib; {
+    description = "Remote desktop viewer for GNOME";
+    mainProgram = "vinagre";
+    homepage = "https://gitlab.gnome.org/Archive/vinagre";
+    license = licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/vinagre/default.nix b/pkgs/desktops/gnome/apps/vinagre/default.nix
deleted file mode 100644
index e1dbf0a71882..000000000000
--- a/pkgs/desktops/gnome/apps/vinagre/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  gtk3,
-  gnome,
-  adwaita-icon-theme,
-  vte,
-  libxml2,
-  gtk-vnc,
-  intltool,
-  libsecret,
-  itstool,
-  wrapGAppsHook3,
-  librsvg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vinagre";
-  version = "3.22.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/vinagre/${lib.versions.majorMinor version}/vinagre-${version}.tar.xz";
-    sha256 = "cd1cdbacca25c8d1debf847455155ee798c3e67a20903df8b228d4ece5505e82";
-  };
-
-  patches = [
-    # Pull fix pending upstream inclusion for -fno-common toolchain support:
-    #   https://gitlab.gnome.org/Archive/vinagre/-/merge_requests/8
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://gitlab.gnome.org/Archive/vinagre/-/commit/c51662cf4338516773d64776c3c92796917ff2bd.diff";
-      sha256 = "0zn8cd93hjdz6rw2d7gfl1ghzkc9h0x40k9l0jx3n5qfwdq4sir8";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    itstool
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    vte
-    libxml2
-    gtk-vnc
-    libsecret
-    adwaita-icon-theme
-    librsvg
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-format-nonliteral";
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "vinagre";
-      attrPath = "gnome.vinagre";
-    };
-  };
-
-  meta = with lib; {
-    description = "Remote desktop viewer for GNOME";
-    mainProgram = "vinagre";
-    homepage = "https://gitlab.gnome.org/Archive/vinagre";
-    license = licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index f87f6b1c9443..22a20af9094c 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -88,10 +88,6 @@ in
 
   nixos-gsettings-overrides = callPackage ./nixos/gsettings-overrides { };
 
-#### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
-
-  vinagre = callPackage ./apps/vinagre { };
-
 #### Games
 
   aisleriot = callPackage ./games/aisleriot { };
@@ -204,6 +200,7 @@ in
   simple-scan = lib.warn "The ‘gnome.simple-scan’ was moved to top-level. Please use ‘pkgs.simple-scan’ directly." pkgs.simple-scan; # Added on 2024-06-22.
   sushi = lib.warn "The ‘gnome.sushi’ was moved to top-level. Please use ‘pkgs.sushi’ directly." pkgs.sushi; # Added on 2024-06-22.
   totem = lib.warn "The ‘gnome.totem’ was moved to top-level. Please use ‘pkgs.totem’ directly." pkgs.totem; # Added on 2024-06-22.
+  vinagre = lib.warn "The ‘gnome.vinagre’ was moved to top-level. Please use ‘pkgs.vinagre’ directly." pkgs.vinagre; # Added on 2024-08-11.
   yelp = lib.warn "The ‘gnome.yelp’ was moved to top-level. Please use ‘pkgs.yelp’ directly." pkgs.yelp; # Added on 2024-06-22.
   yelp-xsl = lib.warn "The ‘gnome.yelp-xsl’ was moved to top-level. Please use ‘pkgs.yelp-xsl’ directly." pkgs.yelp-xsl; # Added on 2024-06-22.
   zenity = lib.warn "The ‘gnome.zenity’ was moved to top-level. Please use ‘pkgs.zenity’ directly." pkgs.zenity; # Added on 2024-06-22.
