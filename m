From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] libmx: remove
Date: Wed, 04 Dec 2024 09:16:35 +0000
Message-ID: <361708.patch.2afe5ab32998@nixpkgs.nixlore.dev>
In-Reply-To: <361708@nixpkgs.nixlore.dev>
References: <361708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361708/commits/2afe5ab32998116d365cade7e1b65eb597c49805
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmx/package.nix | 64 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/li/libmx/package.nix

diff --git a/pkgs/by-name/li/libmx/package.nix b/pkgs/by-name/li/libmx/package.nix
deleted file mode 100644
index 643c671f7792..000000000000
--- a/pkgs/by-name/li/libmx/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib, stdenv, fetchFromGitHub
-, libtool, pkg-config, automake, autoconf, intltool
-, gobject-introspection, gtk2, gtk-doc
-, clutter, clutter-gtk
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libmx";
-  version = "1.4.7";
-
-  src = fetchFromGitHub {
-    owner = "clutter-project";
-    repo = "mx";
-    rev = version;
-    sha256 = "sha256-+heIPSkg3d22xsU48UOTJ9FPLXC7zLivcnabQOM9aEk=";
-  };
-
-  # remove the following superfluous checks
-  preConfigure = ''
-    substituteInPlace "autogen.sh" \
-      --replace '`which intltoolize`' '"x"' \
-      --replace '`which gtkdocize`' '"x"' \
-      --replace '`which autoreconf`' '"x"'
-  '';
-
-  configureFlags = [ "--enable-introspection"
-                     "--without-startup-notification"
-                     "--without-dbus"
-                     "--without-glade"
-                     "--without-clutter-imcontext"
-                     "--without-clutter-gesture"
-                   ];
-
-  configureScript = "sh autogen.sh";
-
-  nativeBuildInputs = [ pkg-config automake autoconf intltool gobject-introspection ];
-  buildInputs = [
-    libtool
-    gtk2 gtk-doc clutter clutter-gtk
-  ];
-
-  # patch to resolve GL errors
-  # source : https://github.com/clutter-project/mx/pull/62
-  preBuild = ''
-    sed -i 's/GLushort/gushort/g' mx/mx-deform-texture.c
-    sed -i 's/GLfloat/gfloat/g' mx/mx-texture-frame.c
-  '';
-
-  meta = with lib; {
-    homepage = "http://www.clutter-project.org/";
-    description = "Clutter-based toolkit";
-    mainProgram = "mx-create-image-cache";
-    longDescription = ''
-      Mx is a widget toolkit using Clutter that provides a set of standard
-      interface elements, including buttons, progress bars, scroll bars and
-      others. It also implements some standard managers. One other interesting
-      feature is the possibility setting style properties from a CSS format
-      file.
-    '';
-    license = licenses.lgpl21;
-    maintainers = [ ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a11a53667b01..f0a31c36a0d6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -644,6 +644,7 @@ mapAliases {
   libixp_hg = libixp;
   libjpeg_drop = throw "'libjpeg_drop' has been renamed to/replaced by 'libjpeg_original'"; # Converted to throw 2024-10-17
   liblastfm = throw "'liblastfm' has been renamed to/replaced by 'libsForQt5.liblastfm'"; # Converted to throw 2024-10-17
+  libmx = throw "'libmx' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   liboop = throw "liboop has been removed as it is unmaintained upstream."; # Added 2024-08-14
   libpqxx_6 = throw "libpqxx_6 has been removed, please use libpqxx"; # Added 2024-10-02
   libpulseaudio-vanilla = libpulseaudio; # Added 2022-04-20
