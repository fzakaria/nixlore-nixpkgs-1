From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cd: init at 5.14
Date: Thu, 23 Nov 2023 05:00:07 +0000
Message-ID: <269369.patch.12b8d86867cd@nixpkgs.nixlore.dev>
In-Reply-To: <269369@nixpkgs.nixlore.dev>
References: <269369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269369/commits/12b8d86867cd1878f2187059e4c48b287a8f593c
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cd/default.nix | 57 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/libraries/cd/default.nix

diff --git a/pkgs/development/libraries/cd/default.nix b/pkgs/development/libraries/cd/default.nix
new file mode 100644
index 000000000000..df8ab516b847
--- /dev/null
+++ b/pkgs/development/libraries/cd/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, fetchurl
+
+, lsb-release
+, which
+, pkg-config
+, gtk3
+, fontconfig
+, ftgl
+, libGLU
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cd";
+  version = "5.14";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/canvasdraw/${version}/Docs%20and%20Sources/${pname}-${version}_Sources.tar.gz";
+    sha256 = "sha256-xE7cBBExyaakKTPIeaZE1r2CjWCyikuFWpzeYV/Fr08=";
+  };
+
+  buildInputs = [
+    lsb-release
+    which
+    pkg-config
+    gtk3
+    fontconfig
+    ftgl
+    libGLU
+  ];
+
+  sourceRoot = "cd/src";
+
+  makeFlags = [
+    "USE_PKGCONFIG=Yes"
+    "USE_GTK3=Yes"
+    "cd"
+    "cdgl"
+    "cdcontextplus"
+  ];
+
+  installPhase = ''
+    install -m755 -d "$out/lib"
+    install -m644 ../lib/*/lib*.so "$out/lib"
+    install -m755 -d "$out/include"
+    install -m644 ../include/* "$out/include"
+  '';
+
+  meta = {
+    description = "C platform-independent graphics library, aka canvasdraw";
+    homepage = "http://www.tecgraf.puc-rio.br/cd/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.puffnfresh ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11769b120333..ff9c7ac3a658 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7152,6 +7152,8 @@ with pkgs;
 
   cc2538-bsl = callPackage ../tools/misc/cc2538-bsl { };
 
+  cd = callPackage ../development/libraries/cd { };
+
   code-browser-qt = libsForQt5.callPackage ../applications/editors/code-browser { withQt = true; };
   code-browser-gtk2 = callPackage ../applications/editors/code-browser { withGtk2 = true; };
   code-browser-gtk = callPackage ../applications/editors/code-browser { withGtk3 = true; };
