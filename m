From: "Matija Obid" <matija.obid@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] guile-cairo-unstable: init at 1.11.2-unstable-2025-03-07
Date: Fri, 23 May 2025 17:09:24 +0000
Message-ID: <410234.patch.52bfc648d854@nixpkgs.nixlore.dev>
In-Reply-To: <410234@nixpkgs.nixlore.dev>
References: <410234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410234/commits/52bfc648d854ccd70fb26d92deb71dce80574351
X-GitHub-Login: mobid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gu/guile-cairo-unstable/package.nix       | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-cairo-unstable/package.nix

diff --git a/pkgs/by-name/gu/guile-cairo-unstable/package.nix b/pkgs/by-name/gu/guile-cairo-unstable/package.nix
new file mode 100644
index 000000000000..756bb9309cfd
--- /dev/null
+++ b/pkgs/by-name/gu/guile-cairo-unstable/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  cairo,
+  expat,
+  guile,
+  guile-lib,
+  pkg-config,
+  autoconf,
+  automake,
+  libtool,
+  texinfo,
+  gettext,
+}:
+
+stdenv.mkDerivation {
+  pname = "guile-cairo";
+  version = "1.11.2-unstable-2026-01-05";
+
+  src = fetchgit {
+    url = "https://git.savannah.gnu.org/git/guile-cairo.git";
+    hash = "sha256-MdXqMl0seOoL8muKOOrR5h4arpCeTunNnrHCEAD+nI4=";
+    rev = "399fbb3f9cb80dca2fefd2fceaedde4c8e75deee";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    texinfo
+    pkg-config
+    gettext
+    libtool
+    guile
+  ];
+
+  buildInputs = [
+    cairo
+    expat
+    guile
+  ];
+
+  preConfigure = ''
+    cp ${gettext}/share/gettext/m4/lib-{ld,link,prefix}.m4 m4
+    autoreconf -fvi
+  '';
+
+  enableParallelBuilding = true;
+
+  doCheck = false; # Cannot find unit-test module from guile-lib
+  nativeCheckInputs = [ guile-lib ];
+
+  meta = {
+    homepage = "https://www.nongnu.org/guile-cairo/";
+    description = "Cairo bindings for GNU Guile";
+    longDescription = ''
+      Guile-Cairo wraps the Cairo graphics library for Guile Scheme.
+
+      Guile-Cairo is complete, wrapping almost all of the Cairo API.  It is API
+      stable, providing a firm base on which to do graphics work.  Finally, and
+      importantly, it is pleasant to use.  You get a powerful and well
+      maintained graphics library with all of the benefits of Scheme: memory
+      management, exceptions, macros, and a dynamic programming environment.
+    '';
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ mobid ];
+    platforms = guile.meta.platforms;
+  };
+}
