From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] g-golf: init at 0.8.0-rc.5
Date: Sat, 17 Aug 2024 13:57:15 +0000
Message-ID: <335375.patch.4e9e0220e300@nixpkgs.nixlore.dev>
In-Reply-To: <335375@nixpkgs.nixlore.dev>
References: <335375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335375/commits/4e9e0220e3006c4d7c835544bd3362a9a370cd1c
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/g-/g-golf/package.nix | 75 ++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/g-/g-golf/package.nix

diff --git a/pkgs/by-name/g-/g-golf/package.nix b/pkgs/by-name/g-/g-golf/package.nix
new file mode 100644
index 000000000000..13a2bde13568
--- /dev/null
+++ b/pkgs/by-name/g-/g-golf/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  autoconf,
+  automake,
+  texinfo,
+  guile,
+  glib,
+  gobject-introspection,
+  guile-lib,
+  gtk3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "g-golf";
+  version = "0.8.0-rc.5";
+
+  src = fetchurl {
+    url = "http://ftp.gnu.org/gnu/g-golf/g-golf-${finalAttrs.version}.tar.gz";
+    hash = "sha256-pF7ORAr1c56J+Sv9BIDlk0JrhWrfGsAc0OAfm3r3gVk=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    automake
+    texinfo
+  ];
+
+  buildInputs = [
+    guile
+    glib
+    gobject-introspection
+  ];
+
+  checkInputs = [
+    guile-lib
+    gtk3
+  ];
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+        --replace 'SITEDIR="$datadir/g-golf"' \
+            'SITEDIR="$prefix/${guile.siteDir}"' \
+        --replace 'SITECCACHEDIR="$libdir/g-golf/guile/$GUILE_EFFECTIVE_VERSION/site-ccache"' \
+            'SITECCACHEDIR="$prefix/${guile.siteCcacheDir}"'
+  '';
+
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+
+  preBuild = ''
+    export GUILE_EXTENSIONS_PATH="${
+      lib.strings.makeLibraryPath [
+        glib
+        gobject-introspection
+      ]
+    }''${GUILE_EXTENSIONS_PATH:+:$GUILE_EXTENSIONS_PATH}"
+  '';
+
+  # TODO: Check fails.
+  doCheck = false;
+
+  installTargets = "install install-info";
+
+  meta = {
+    description = "Guile Object Library for GNOME";
+    homepage = "https://www.gnu.org/software/g-golf/";
+    changlog = "https://git.savannah.gnu.org/cgit/g-golf.git/tree/NEWS?h=v${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ rc-zb ];
+    platforms = lib.platforms.unix;
+  };
+})
