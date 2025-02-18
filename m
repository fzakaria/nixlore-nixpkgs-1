From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rivet: move to pkgs/by-name
Date: Tue, 18 Feb 2025 08:50:56 +0000
Message-ID: <383055.patch.fd786ff3805e@nixpkgs.nixlore.dev>
In-Reply-To: <383055@nixpkgs.nixlore.dev>
References: <383055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383055/commits/fd786ff3805efea7611eca20d4fff2a13cd79117
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rivet/package.nix             | 119 ++++++++++++++++++
 .../libraries/physics/rivet/default.nix       | 119 ------------------
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 119 insertions(+), 123 deletions(-)
 create mode 100644 pkgs/by-name/ri/rivet/package.nix
 delete mode 100644 pkgs/development/libraries/physics/rivet/default.nix

diff --git a/pkgs/by-name/ri/rivet/package.nix b/pkgs/by-name/ri/rivet/package.nix
new file mode 100644
index 000000000000..cb7ceda22827
--- /dev/null
+++ b/pkgs/by-name/ri/rivet/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fastjet,
+  fastjet-contrib,
+  ghostscript,
+  graphicsmagick-imagemagick-compat,
+  hdf5,
+  hepmc3,
+  highfive,
+  less,
+  pkg-config,
+  python3,
+  rsync,
+  texliveBasic,
+  yoda,
+  which,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rivet";
+  version = "4.0.2";
+
+  src = fetchurl {
+    url = "https://www.hepforge.org/archive/rivet/Rivet-${version}.tar.bz2";
+    hash = "sha256-ZaOzb0K/94LtJ2eTDmaeCbFAiZYF15cvyPd3hbSogsA=";
+  };
+
+  latex = texliveBasic.withPackages (
+    ps: with ps; [
+      collection-pstricks
+      collection-fontsrecommended
+      l3kernel
+      l3packages
+      mathastext
+      pgf
+      relsize
+      sansmath
+      sfmath
+      siunitx
+      xcolor
+      xkeyval
+      xstring
+    ]
+  );
+
+  nativeBuildInputs = [
+    rsync
+    makeWrapper
+    pkg-config
+  ];
+  buildInputs = [
+    graphicsmagick-imagemagick-compat
+    hepmc3
+    highfive
+    python3
+    latex
+    python3.pkgs.yoda
+  ];
+  propagatedBuildInputs = [
+    hdf5
+    fastjet
+    fastjet-contrib
+  ];
+
+  preConfigure = ''
+    substituteInPlace configure \
+      --replace-fail 'if test $HEPMC_VERSION -le 310; then' 'if false; then'
+    substituteInPlace bin/rivet-build.in \
+      --replace-fail 'num_jobs=$(getconf _NPROCESSORS_ONLN)' 'num_jobs=''${NIX_BUILD_CORES:-$(getconf _NPROCESSORS_ONLN)}' \
+      --replace-fail 'which' '"${which}/bin/which"' \
+      --replace-fail 'mycxx=' 'mycxx=${stdenv.cc}/bin/${
+        if stdenv.cc.isClang or false then "clang++" else "g++"
+      }  #' \
+      --replace-fail 'mycxxflags="' "mycxxflags=\"$NIX_CFLAGS_COMPILE $NIX_CXXSTDLIB_COMPILE $NIX_CFLAGS_LINK "
+  '';
+
+  preInstall = ''
+    substituteInPlace bin/make-plots \
+      --replace-fail '"which"' '"${which}/bin/which"' \
+      --replace-fail '"latex"' '"'$latex'/bin/latex"' \
+      --replace-fail '"dvips"' '"'$latex'/bin/dvips"' \
+      --replace-fail '"ps2pdf"' '"${ghostscript}/bin/ps2pdf"' \
+      --replace-fail '"ps2eps"' '"${ghostscript}/bin/ps2eps"' \
+      --replace-fail '"kpsewhich"' '"'$latex'/bin/kpsewhich"' \
+      --replace-fail '"convert"' '"${graphicsmagick-imagemagick-compat.out}/bin/convert"'
+    substituteInPlace bin/rivet \
+      --replace-fail '"less"' '"${less}/bin/less"'
+    substituteInPlace bin/rivet-mkhtml-tex \
+      --replace-fail '"make-plots"' \"$out/bin/make-plots\" \
+      --replace-fail '"rivet-cmphistos"' \"$out/bin/rivet-cmphistos\" \
+      --replace-fail 'ch_cmd = [sys.executable, os.path.join(os.path.dirname(__file__),' 'ch_cmd = [('
+  '';
+
+  configureFlags = [
+    "--with-fastjet=${fastjet}"
+    "--with-yoda=${yoda}"
+    "--with-hepmc3=${hepmc3}"
+    "--with-highfive=${highfive}"
+  ];
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    for prog in "$out"/bin/*; do
+      wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
+    done
+  '';
+
+  meta = {
+    description = "Framework for comparison of experimental measurements from high-energy particle colliders to theory predictions";
+    license = lib.licenses.gpl3;
+    homepage = "https://rivet.hepforge.org";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/development/libraries/physics/rivet/default.nix b/pkgs/development/libraries/physics/rivet/default.nix
deleted file mode 100644
index adf5ae595efe..000000000000
--- a/pkgs/development/libraries/physics/rivet/default.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fastjet,
-  fastjet-contrib,
-  ghostscript,
-  hdf5,
-  hepmc3,
-  highfive,
-  imagemagick,
-  less,
-  pkg-config,
-  python3,
-  rsync,
-  texliveBasic,
-  yoda,
-  which,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rivet";
-  version = "4.0.2";
-
-  src = fetchurl {
-    url = "https://www.hepforge.org/archive/rivet/Rivet-${version}.tar.bz2";
-    hash = "sha256-ZaOzb0K/94LtJ2eTDmaeCbFAiZYF15cvyPd3hbSogsA=";
-  };
-
-  latex = texliveBasic.withPackages (
-    ps: with ps; [
-      collection-pstricks
-      collection-fontsrecommended
-      l3kernel
-      l3packages
-      mathastext
-      pgf
-      relsize
-      sansmath
-      sfmath
-      siunitx
-      xcolor
-      xkeyval
-      xstring
-    ]
-  );
-
-  nativeBuildInputs = [
-    rsync
-    makeWrapper
-    pkg-config
-  ];
-  buildInputs = [
-    hepmc3
-    highfive
-    imagemagick
-    python3
-    latex
-    python3.pkgs.yoda
-  ];
-  propagatedBuildInputs = [
-    hdf5
-    fastjet
-    fastjet-contrib
-  ];
-
-  preConfigure = ''
-    substituteInPlace configure \
-      --replace-fail 'if test $HEPMC_VERSION -le 310; then' 'if false; then'
-    substituteInPlace bin/rivet-build.in \
-      --replace-fail 'num_jobs=$(getconf _NPROCESSORS_ONLN)' 'num_jobs=''${NIX_BUILD_CORES:-$(getconf _NPROCESSORS_ONLN)}' \
-      --replace-fail 'which' '"${which}/bin/which"' \
-      --replace-fail 'mycxx=' 'mycxx=${stdenv.cc}/bin/${
-        if stdenv.cc.isClang or false then "clang++" else "g++"
-      }  #' \
-      --replace-fail 'mycxxflags="' "mycxxflags=\"$NIX_CFLAGS_COMPILE $NIX_CXXSTDLIB_COMPILE $NIX_CFLAGS_LINK "
-  '';
-
-  preInstall = ''
-    substituteInPlace bin/make-plots \
-      --replace-fail '"which"' '"${which}/bin/which"' \
-      --replace-fail '"latex"' '"'$latex'/bin/latex"' \
-      --replace-fail '"dvips"' '"'$latex'/bin/dvips"' \
-      --replace-fail '"ps2pdf"' '"${ghostscript}/bin/ps2pdf"' \
-      --replace-fail '"ps2eps"' '"${ghostscript}/bin/ps2eps"' \
-      --replace-fail '"kpsewhich"' '"'$latex'/bin/kpsewhich"' \
-      --replace-fail '"convert"' '"${imagemagick.out}/bin/convert"'
-    substituteInPlace bin/rivet \
-      --replace-fail '"less"' '"${less}/bin/less"'
-    substituteInPlace bin/rivet-mkhtml-tex \
-      --replace-fail '"make-plots"' \"$out/bin/make-plots\" \
-      --replace-fail '"rivet-cmphistos"' \"$out/bin/rivet-cmphistos\" \
-      --replace-fail 'ch_cmd = [sys.executable, os.path.join(os.path.dirname(__file__),' 'ch_cmd = [('
-  '';
-
-  configureFlags = [
-    "--with-fastjet=${fastjet}"
-    "--with-yoda=${yoda}"
-    "--with-hepmc3=${hepmc3}"
-    "--with-highfive=${highfive}"
-  ];
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    for prog in "$out"/bin/*; do
-      wrapProgram "$prog" --set PYTHONPATH $PYTHONPATH:$(toPythonPath "$out")
-    done
-  '';
-
-  meta = with lib; {
-    description = "Framework for comparison of experimental measurements from high-energy particle colliders to theory predictions";
-    license = licenses.gpl3;
-    homepage = "https://rivet.hepforge.org";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ veprbl ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb69df388926..e289c52ded44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17364,10 +17364,6 @@ with pkgs;
     hepmc = hepmc2;
   };
 
-  rivet = callPackage ../development/libraries/physics/rivet {
-    imagemagick = graphicsmagick-imagemagick-compat;
-  };
-
   yoda-with-root = lowPrio (yoda.override {
     withRootSupport = true;
   });
