From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] iup: init at 3.31
Date: Thu, 23 Nov 2023 05:00:09 +0000
Message-ID: <269369.patch.499956e475a9@nixpkgs.nixlore.dev>
In-Reply-To: <269369@nixpkgs.nixlore.dev>
References: <269369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269369/commits/499956e475a902c024755d7d3e8364dc2a81393b
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/iup/default.nix | 74 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/libraries/iup/default.nix

diff --git a/pkgs/development/libraries/iup/default.nix b/pkgs/development/libraries/iup/default.nix
new file mode 100644
index 000000000000..3e20d5ed6290
--- /dev/null
+++ b/pkgs/development/libraries/iup/default.nix
@@ -0,0 +1,74 @@
+{ lib
+, stdenv
+, fetchurl
+
+, lsb-release
+, which
+, pkg-config
+, gtk3
+, cd
+, libGLU
+, ftgl  
+, im
+}:
+
+
+stdenv.mkDerivation rec {
+  pname = "iup";
+  version = "3.31";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/iup/${version}/Docs%20and%20Sources/${pname}-${version}_Sources.tar.gz";
+    sha256 = "sha256-rYL2KweC5G/31KsWdl3yHLF+Z6xrjnLFDMhVH/VKFHQ=";
+  };
+
+  buildInputs = [
+    lsb-release
+    which
+    pkg-config
+    gtk3
+    cd
+    libGLU
+    ftgl
+    im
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
+    maintainers = [ lib.maintainers.puffnfresh ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9f496d2512d..849d917372ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22236,6 +22236,8 @@ with pkgs;
 
   itk = itk_5;
 
+  iup = callPackage ../development/libraries/iup { };
+
   jama = callPackage ../development/libraries/jama { };
 
   jansson = callPackage ../development/libraries/jansson { };
