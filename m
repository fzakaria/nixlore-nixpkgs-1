From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] iup: init at 3.31
Date: Thu, 12 Sep 2024 23:05:52 +0000
Message-ID: <341468.patch.29ff1fd74e82@nixpkgs.nixlore.dev>
In-Reply-To: <341468@nixpkgs.nixlore.dev>
References: <341468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341468/commits/29ff1fd74e827275af8f688d1bd50d6254340e4f
X-GitHub-Login: Saturn745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move to by-name

Remove puffnfresh as a maintainer and format

Update deps

Co-authored-by: Saturn745 <gitcommits.8lvon@passinbox.com>

Apply suggested changes
---
 pkgs/by-name/iu/iup/package.nix | 77 +++++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/iu/iup/package.nix

diff --git a/pkgs/by-name/iu/iup/package.nix b/pkgs/by-name/iu/iup/package.nix
new file mode 100644
index 000000000000..83748b89fee7
--- /dev/null
+++ b/pkgs/by-name/iu/iup/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+
+  lsb-release,
+  which,
+  pkg-config,
+  gtk3,
+  canvasdraw,
+  libGLU,
+  ftgl,
+  imtoolkit,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "iup";
+  version = "3.31";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/iup/${version}/Docs%20and%20Sources/${pname}-${version}_Sources.tar.gz";
+    hash = "sha256-rYL2KweC5G/31KsWdl3yHLF+Z6xrjnLFDMhVH/VKFHQ=";
+  };
+
+  nativeBuildInputs = [
+    lsb-release
+    which
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk3
+    canvasdraw
+    libGLU
+    ftgl
+    imtoolkit
+  ];
+
+  makeFlags = [
+    "USE_PKGCONFIG=Yes"
+    "USE_GTK3=Yes"
+    "USE_STATIC="
+    "LINK_CAIRO=Yes"
+
+    "iup"
+    "iupgtk"
+    "iupcd"
+    "iupcontrols"
+    "iupgl"
+    "iup_plot"
+    "iup_mglplot"
+    "iupglcontrols"
+    "iupim"
+    "iupole"
+    "iup_scintilla"
+    "iupim"
+    "iuptuio"
+    "iupimglib"
+    "ledc"
+    "iupview"
+  ];
+
+  installPhase = ''
+    install -m755 -d "$out/lib"
+    install -m644 lib/*/lib*.so "$out/lib"
+    install -m755 -d "$out/include"
+    install -m644 include/* "$out/include"
+  '';
+
+  meta = {
+    description = "C cross platform GUI toolkit";
+    homepage = "https://www.tecgraf.puc-rio.br/iup/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ saturn745 ];
+    platforms = lib.platforms.linux;
+  };
+}
