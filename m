From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] im: init at 3.15
Date: Thu, 23 Nov 2023 05:00:08 +0000
Message-ID: <269369.patch.e2b65c325f24@nixpkgs.nixlore.dev>
In-Reply-To: <269369@nixpkgs.nixlore.dev>
References: <269369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269369/commits/e2b65c325f249294975870d759500417bbf733d6
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/im/default.nix | 55 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/libraries/im/default.nix

diff --git a/pkgs/development/libraries/im/default.nix b/pkgs/development/libraries/im/default.nix
new file mode 100644
index 000000000000..22feadf0e12f
--- /dev/null
+++ b/pkgs/development/libraries/im/default.nix
@@ -0,0 +1,55 @@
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
+, fftw
+, fftwFloat
+, lua
+}:
+
+stdenv.mkDerivation rec {
+  pname = "im";
+  version = "3.15";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/imtoolkit/${version}/Docs%20and%20Sources/${pname}-${version}_Sources.tar.gz";
+    sha256 = "sha256-NsxCV/j1+BEouFS7O+KcXL3QkUdlKPMVr2ZtCTC5tX4=";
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
+    fftw
+    fftwFloat
+    lua
+  ];
+
+  sourceRoot = "im/src";
+
+  installPhase = ''
+    install -m755 -d "$out/lib"
+    install -m644 ../lib/*/lib*.so "$out/lib"
+    install -m755 -d "$out/include"
+    install -m644 ../include/* "$out/include"
+  '';
+
+  meta = {
+    description = "Toolkit for Digital Imaging";
+    homepage = "http://www.tecgraf.puc-rio.br/im/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.puffnfresh ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff9c7ac3a658..f9f496d2512d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22136,6 +22136,8 @@ with pkgs;
 
   ilmbase = callPackage ../development/libraries/ilmbase { };
 
+  im = callPackage ../development/libraries/im { };
+
   imgui = callPackage ../development/libraries/imgui { };
 
   imtui = callPackage ../development/libraries/imtui { };
