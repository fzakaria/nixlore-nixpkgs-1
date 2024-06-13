From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/47] gitg: Move from gnome scope to top-level
Date: Thu, 13 Jun 2024 21:48:35 +0000
Message-ID: <319659.patch.1399e572f262@nixpkgs.nixlore.dev>
In-Reply-To: <319659@nixpkgs.nixlore.dev>
References: <319659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319659/commits/1399e572f26244e7069af7749bcb25f6231154b0
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses gvfs from top-level now.
---
 pkgs/by-name/gi/gitg/package.nix          | 99 +++++++++++++++++++++++
 pkgs/desktops/gnome/default.nix           |  3 +-
 pkgs/desktops/gnome/misc/gitg/default.nix | 99 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 4 files changed, 100 insertions(+), 103 deletions(-)
 create mode 100644 pkgs/by-name/gi/gitg/package.nix
 delete mode 100644 pkgs/desktops/gnome/misc/gitg/default.nix

diff --git a/pkgs/by-name/gi/gitg/package.nix b/pkgs/by-name/gi/gitg/package.nix
new file mode 100644
index 000000000000..923f1ccc28bf
--- /dev/null
+++ b/pkgs/by-name/gi/gitg/package.nix
@@ -0,0 +1,99 @@
+{ lib
+, stdenv
+, fetchurl
+, vala
+, pkg-config
+, gtk3
+, glib
+, gpgme
+, json-glib
+, wrapGAppsHook3
+, libpeas
+, bash
+, gobject-introspection
+, gtksourceview4
+, gsettings-desktop-schemas
+, gnome
+, gspell
+, gvfs
+, shared-mime-info
+, libgee
+, libgit2-glib
+, libhandy
+, libsecret
+, libxml2
+, meson
+, ninja
+, python3
+, libdazzle
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gitg";
+  version = "44";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    hash = "sha256-NCoxaE2rlnHNNBvT485mWtzuBGDCoIHdxJPNvAMTJTA=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    python3
+    vala
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gpgme
+    gsettings-desktop-schemas
+    gtk3
+    gtksourceview4
+    gspell
+    gvfs
+    json-glib
+    libdazzle
+    libgee
+    libgit2-glib
+    libhandy
+    libpeas
+    libsecret
+    libxml2
+  ];
+
+  doCheck = true;
+
+  postPatch = ''
+    patchShebangs meson_post_install.py
+
+    substituteInPlace tests/libgitg/test-commit.vala --replace-fail "/bin/bash" "${bash}/bin/bash"
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # Thumbnailers
+      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
+    )
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = pname;
+    };
+  };
+
+  strictDeps = true;
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/GNOME/gitg";
+    description = "GNOME GUI client to view git repositories";
+    mainProgram = "gitg";
+    maintainers = with maintainers; [ domenkozar Luflosi ];
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 76f43497c4a0..5d4913feabdd 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -192,8 +192,6 @@ in
 
 #### Misc -- other packages on http://ftp.gnome.org/pub/GNOME/sources/
 
-  gitg = callPackage ./misc/gitg { };
-
   gnome-applets = callPackage ./misc/gnome-applets { };
 
   gnome-flashback = callPackage ./misc/gnome-flashback { };
@@ -229,6 +227,7 @@ in
   file-roller = lib.warn "The ‘gnome.file-roller’ was moved to top-level. Please use ‘pkgs.file-roller’ directly." pkgs.file-roller; # Added on 2024-06-13.
   geary = lib.warn "The ‘gnome.geary’ was moved to top-level. Please use ‘pkgs.geary’ directly." pkgs.geary; # Added on 2024-06-22.
   ghex = lib.warn "The ‘gnome.ghex’ was moved to top-level. Please use ‘pkgs.ghex’ directly." pkgs.ghex; # Added on 2024-06-22.
+  gitg = lib.warn "The ‘gnome.gitg’ was moved to top-level. Please use ‘pkgs.gitg’ directly." pkgs.gitg; # Added on 2024-06-22.
   gnome-autoar = lib.warn "The ‘gnome.gnome-autoar’ was moved to top-level. Please use ‘pkgs.gnome-autoar’ directly." pkgs.gnome-autoar; # Added on 2024-06-13.
   gnome-common = lib.warn "The ‘gnome.gnome-common’ was moved to top-level. Please use ‘pkgs.gnome-common’ directly." pkgs.gnome-common; # Added on 2024-06-22.
   gnome-calculator = lib.warn "The ‘gnome.gnome-calculator’ was moved to top-level. Please use ‘pkgs.gnome-calculator’ directly." pkgs.gnome-calculator; # Added on 2024-06-22.
diff --git a/pkgs/desktops/gnome/misc/gitg/default.nix b/pkgs/desktops/gnome/misc/gitg/default.nix
deleted file mode 100644
index 923f1ccc28bf..000000000000
--- a/pkgs/desktops/gnome/misc/gitg/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, vala
-, pkg-config
-, gtk3
-, glib
-, gpgme
-, json-glib
-, wrapGAppsHook3
-, libpeas
-, bash
-, gobject-introspection
-, gtksourceview4
-, gsettings-desktop-schemas
-, gnome
-, gspell
-, gvfs
-, shared-mime-info
-, libgee
-, libgit2-glib
-, libhandy
-, libsecret
-, libxml2
-, meson
-, ninja
-, python3
-, libdazzle
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gitg";
-  version = "44";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-NCoxaE2rlnHNNBvT485mWtzuBGDCoIHdxJPNvAMTJTA=";
-  };
-
-  nativeBuildInputs = [
-    gobject-introspection
-    meson
-    ninja
-    pkg-config
-    python3
-    vala
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gpgme
-    gsettings-desktop-schemas
-    gtk3
-    gtksourceview4
-    gspell
-    gvfs
-    json-glib
-    libdazzle
-    libgee
-    libgit2-glib
-    libhandy
-    libpeas
-    libsecret
-    libxml2
-  ];
-
-  doCheck = true;
-
-  postPatch = ''
-    patchShebangs meson_post_install.py
-
-    substituteInPlace tests/libgitg/test-commit.vala --replace-fail "/bin/bash" "${bash}/bin/bash"
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      # Thumbnailers
-      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
-    )
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-    };
-  };
-
-  strictDeps = true;
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/GNOME/gitg";
-    description = "GNOME GUI client to view git repositories";
-    mainProgram = "gitg";
-    maintainers = with maintainers; [ domenkozar Luflosi ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6942713269c1..5e06812e9c1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30995,8 +30995,6 @@ with pkgs;
 
   gitolite = callPackage ../applications/version-management/gitolite { };
 
-  inherit (gnome) gitg;
-
   gmrun = callPackage ../applications/misc/gmrun { };
 
   gnucash = callPackage ../applications/office/gnucash { };
