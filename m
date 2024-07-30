From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclmagick: init at 1.3.43
Date: Tue, 30 Jul 2024 16:48:28 +0000
Message-ID: <331124.patch.d50aa83cc466@nixpkgs.nixlore.dev>
In-Reply-To: <331124@nixpkgs.nixlore.dev>
References: <331124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331124/commits/d50aa83cc466d2f1bfb4779a3c4739b4046e3c3b
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tclmagick/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/tc/tclmagick/package.nix

diff --git a/pkgs/by-name/tc/tclmagick/package.nix b/pkgs/by-name/tc/tclmagick/package.nix
new file mode 100644
index 000000000000..f5d0bc4b152f
--- /dev/null
+++ b/pkgs/by-name/tc/tclmagick/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  tcl,
+  fetchzip,
+  graphicsmagick,
+  tk,
+}:
+
+tcl.mkTclDerivation rec {
+  pname = "tclmagick";
+  version = "1.3.43";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/graphicsmagick/GraphicsMagick-${version}.tar.xz";
+    hash = "sha256-CpZztiBF0HqH4XWIAyE9IbZVpBcgrDzyASv47wTneQ0=";
+  };
+
+  sourceRoot = src.name + "/TclMagick";
+
+  buildInputs = [
+    graphicsmagick
+    tk
+  ];
+
+  configureFlags = [
+    "--with-tk=${lib.getLib tk}/lib"
+    "--with-tkinclude=${lib.getDev tk}/include"
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Tcl and Tk Interfaces to GraphicsMagick and ImageMagick";
+    homepage = "http://www.graphicsmagick.org/TclMagick/doc/";
+    license = lib.licenses.tcltk;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
