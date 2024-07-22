From: "Federico Ravasio" <ravasio.federico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openfoam-com: init at 2412
Date: Mon, 22 Jul 2024 18:10:31 +0000
Message-ID: <329213.patch.e1cdf0d0c54b@nixpkgs.nixlore.dev>
In-Reply-To: <329213@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213/commits/e1cdf0d0c54b45bd6cd01830a3fd8b5eef0ced2e
X-GitHub-Login: razielgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/index.md                         |   1 +
 doc/packages/openfoam-com.section.md          |  26 ++
 doc/redirects.json                            |   6 +
 maintainers/maintainer-list.nix               |   6 +
 pkgs/by-name/op/openfoam-com/2412.nix         |   6 +
 pkgs/by-name/op/openfoam-com/generic.nix      | 270 ++++++++++++++++++
 pkgs/by-name/op/openfoam-com/mk-extension.nix |  61 ++++
 pkgs/by-name/op/openfoam-com/package.nix      |   1 +
 .../op/openfoam-com/test-ext/Make/files       |   3 +
 .../op/openfoam-com/test-ext/Make/options     |   9 +
 pkgs/by-name/op/openfoam-com/test-ext/foo.C   |   9 +
 pkgs/by-name/op/openfoam-com/tests.nix        |  88 ++++++
 pkgs/top-level/all-packages.nix               |   2 +
 13 files changed, 488 insertions(+)
 create mode 100644 doc/packages/openfoam-com.section.md
 create mode 100644 pkgs/by-name/op/openfoam-com/2412.nix
 create mode 100644 pkgs/by-name/op/openfoam-com/generic.nix
 create mode 100644 pkgs/by-name/op/openfoam-com/mk-extension.nix
 create mode 100644 pkgs/by-name/op/openfoam-com/package.nix
 create mode 100644 pkgs/by-name/op/openfoam-com/test-ext/Make/files
 create mode 100644 pkgs/by-name/op/openfoam-com/test-ext/Make/options
 create mode 100644 pkgs/by-name/op/openfoam-com/test-ext/foo.C
 create mode 100644 pkgs/by-name/op/openfoam-com/tests.nix

diff --git a/doc/packages/index.md b/doc/packages/index.md
index 89d7e477e76f..de9ee9f74019 100644
--- a/doc/packages/index.md
+++ b/doc/packages/index.md
@@ -21,6 +21,7 @@ lhapdf.section.md
 locales.section.md
 etc-files.section.md
 nginx.section.md
+openfoam-com.section.md
 opengl.section.md
 shell-helpers.section.md
 steam.section.md
diff --git a/doc/packages/openfoam-com.section.md b/doc/packages/openfoam-com.section.md
new file mode 100644
index 000000000000..71f4f22b7a14
--- /dev/null
+++ b/doc/packages/openfoam-com.section.md
@@ -0,0 +1,26 @@
+# OpenFOAM (com) {#sec-openfoam-com}
+
+Unfortunately, OpenFOAM binaries assume you execute them via `bash`, after sourcing `$OPENFOAM_DIR/etc/bashrc`.
+To avoid this, binaries from the derivation are wrapped so that they are executed with these requirements.
+
+Additionally, most of its binaries are also able to run in parallel via `mpi`.
+To make invocations easier, each binary is also wrapped to run via `mpi`, such as `simpleFoam-mpi`.
+
+## How to compile and use OpenFOAM extensions {#how-to-compile-and-use-openfoam-com-extensions}
+
+The derivation exposes a function to compile extensions:
+
+```nix
+fooExt = openfoam.mkExtension {
+  name = "foo";
+  src = ./test-ext;
+};
+```
+
+If your extension is an executable, it can be added to `$PATH` as any other executable.
+
+If, instead, it's a shared object (`.so`) meant to be loaded by other OpenFOAM binaries, it should be added to `LD_LIBRARY_PATH`:
+
+```nix
+LD_LIBRARY_PATH = lib.makeLibraryPath [fooExt];
+```
diff --git a/doc/redirects.json b/doc/redirects.json
index ddf3626bbd34..d8af4a4df997 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -8,6 +8,9 @@
   "ex-build-helpers-extendMkDerivation": [
     "index.html#ex-build-helpers-extendMkDerivation"
   ],
+  "how-to-compile-and-use-openfoam-com-extensions": [
+    "index.html#how-to-compile-and-use-openfoam-com-extensions"
+  ],
   "neovim": [
     "index.html#neovim"
   ],
@@ -98,6 +101,9 @@
   "sec-nixpkgs-release-25.05-lib-deprecations": [
     "release-notes.html#sec-nixpkgs-release-25.05-lib-deprecations"
   ],
+  "sec-openfoam-com": [
+    "index.html#sec-openfoam-com"
+  ],
   "sec-overlays-install": [
     "index.html#sec-overlays-install"
   ],
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4cbe626b108e..ab17363a6316 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19427,6 +19427,12 @@
     githubId = 45141270;
     name = "Steve Mathew Joy";
   };
+  razielgn = {
+    email = "ravasio.federico@gmail.com";
+    github = "razielgn";
+    githubId = 237493;
+    name = "Federico Ravasio";
+  };
   razvan = {
     email = "razvan.panda@gmail.com";
     github = "freeman42x";
diff --git a/pkgs/by-name/op/openfoam-com/2412.nix b/pkgs/by-name/op/openfoam-com/2412.nix
new file mode 100644
index 000000000000..9b423f8cf13c
--- /dev/null
+++ b/pkgs/by-name/op/openfoam-com/2412.nix
@@ -0,0 +1,6 @@
+{ callPackage }:
+callPackage ./generic.nix {
+  version = "2412";
+  sourceRev = "OpenFOAM-v2412";
+  sourceHash = "sha256-07dZQP8PZvVv+L+81RadRTv01t02SfaxTuX1FfrxDxc=";
+}
diff --git a/pkgs/by-name/op/openfoam-com/generic.nix b/pkgs/by-name/op/openfoam-com/generic.nix
new file mode 100644
index 000000000000..822c077e2027
--- /dev/null
+++ b/pkgs/by-name/op/openfoam-com/generic.nix
@@ -0,0 +1,270 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  bash,
+  mpi,
+  gmp,
+  mpfr,
+  gnum4,
+  makeWrapper,
+  makeOverridable,
+  flex,
+  zlib,
+  scotch,
+  cgal,
+  metis,
+  fftw,
+  boost,
+  bison,
+  removeReferencesTo,
+  callPackage,
+
+  # Args to override
+  version,
+  sourceRev,
+  sourceHash,
+}:
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    # NOTE: openfoam-com recommends scotch 6, see https://develop.openfoam.com/Development/openfoam/-/commit/0a01492397dc8dcad003f36c7b63adda0ec5bcf1
+    scotch_6 = scotch.overrideAttrs (prev: rec {
+      version = "6.1.3";
+
+      src = fetchFromGitLab {
+        domain = "gitlab.inria.fr";
+        owner = "scotch";
+        repo = "scotch";
+        rev = "v${version}";
+        hash = "sha256-MBrsx/AV7OxXhKTqsGQ0ronEykOkaSO7jxUMrH+eJao=";
+      };
+
+      nativeBuildInputs = [ ];
+
+      buildInputs = [
+        bison
+        mpi
+        flex
+        zlib
+      ];
+
+      preConfigure = ''
+        cd src
+        ln -s Make.inc/Makefile.inc.x86-64_pc_linux2 Makefile.inc
+      '';
+
+      buildFlags = [ "scotch ptscotch" ];
+
+      installFlags = [ "prefix=\${out}" ];
+    });
+  in
+  {
+    pname = "openfoam-com";
+
+    inherit version;
+
+    src = fetchFromGitLab {
+      domain = "develop.openfoam.com";
+      owner = "Development";
+      repo = "openfoam";
+      rev = sourceRev;
+      hash = sourceHash;
+    };
+
+    nativeBuildInputs = [
+      makeWrapper
+      bash
+      gnum4
+      flex
+      removeReferencesTo
+    ];
+
+    buildInputs =
+      [
+        boost
+        cgal
+        fftw
+        metis
+        mpi
+        scotch_6
+        zlib
+      ]
+      ++ lib.optionals (lib.strings.versionOlder finalAttrs.version "2306") [
+        gmp
+        mpfr
+      ];
+
+    outputs = [
+      "out"
+      "dev"
+      "tutorials"
+    ];
+
+    stripDebugList = [ "platforms" ];
+    separateDebugInfo = true;
+
+    postPatch =
+      ''
+        patchShebangs ./
+
+        echo "system dependencies" > ThirdParty
+      ''
+      + lib.optionalString (lib.strings.versionOlder finalAttrs.version "2406") ''
+        substituteInPlace wmake/rules/General/Gcc/c++ \
+          --replace-fail "-std=c++11" "-std=c++14 -D_GLIBCXX_USE_CXX14_ABI=0"
+      '';
+
+    configurePhase = ''
+      bin/tools/foamConfigurePaths \
+        -cgal-path "${cgal}" \
+        -metis-path "${metis}"
+
+      substituteInPlace wmake/scripts/have_scotch \
+        --replace-fail "local warn=\"==> skip scotch\"" \
+          " \
+            export HAVE_SCOTCH=true \
+            SCOTCH_ARCH_PATH="${scotch_6.dev}" \
+            SCOTCH_INC_DIR="${scotch_6.dev}/include" \
+            SCOTCH_LIB_DIR="${scotch_6}/lib" \
+            SCOTCH_VERSION="${scotch_6.version}" \
+          " \
+        --replace-fail "local incName=\"scotch.h\"" "return 0"
+
+      substituteInPlace wmake/scripts/have_scotch \
+        --replace-fail "local warn=\"==> skip ptscotch\"" \
+          " \
+            export HAVE_PTSCOTCH=true \
+            PTSCOTCH_ARCH_PATH="${scotch_6.dev}" \
+            PTSCOTCH_INC_DIR="${scotch_6.dev}/include" \
+            PTSCOTCH_LIB_DIR="${scotch_6}/lib" \
+          " \
+        --replace-fail "local incName=\"ptscotch.h\"" "return 0"
+
+      substituteInPlace wmake/scripts/have_fftw \
+        --replace-fail "local incName=\"fftw3.h\"" \
+            " \
+            export HAVE_FFTW=true \
+            FFTW_ARCH_PATH="${fftw.dev}" \
+            FFTW_INC_DIR="${fftw.dev}/include" \
+            FFTW_LIB_DIR="${fftw}/lib" \
+            " \
+        --replace-fail "local libName=\"libfftw3\"" \ "return 0"
+
+      substituteInPlace wmake/scripts/have_boost \
+        --replace-fail "local incName=\"boost/version.hpp\"" \
+            " \
+            export HAVE_BOOST=true \
+            BOOST_ARCH_PATH="${boost.dev}" \
+            BOOST_INC_DIR="${boost.dev}/include" \
+            BOOST_LIB_DIR="${boost}/lib" \
+            " \
+        --replace-fail "local libName=\"libboost_system\"" \ "return 0"
+
+      bin/tools/create-mpi-config -write-openmpi
+
+      set +e
+      source etc/bashrc
+      set -e
+    '';
+
+    buildPhase = ''
+      export WM_NCOMPPROCS="$NIX_BUILD_CORES"
+
+      ./Allwmake -j -q
+    '';
+
+    installPhase = ''
+      mkdir -p "$out" "$dev" "$tutorials"
+
+      cp -av bin "$out/bin"
+      cp -av etc "$out/etc"
+      cp -av META-INFO "$out/META-INFO"
+      cp -av ThirdParty "$out/ThirdParty"
+
+      mkdir -p "$out/platforms"
+      cp -av "platforms/$WM_OPTIONS" "$out/platforms/$WM_OPTIONS"
+
+      cp -av wmake "$out/wmake"
+      cp -av Allwmake "$out/Allwmake"
+
+      mkdir -p "$out/platforms/tools"
+      cp -av "platforms/tools/$WM_ARCH$WM_COMPILER" "$out/platforms/tools/$WM_ARCH$WM_COMPILER"
+
+      cp -av applications "$dev/applications"
+      cp -av src "$dev/src"
+
+      cp -av tutorials "$tutorials/tutorials"
+    '';
+
+    postFixup = ''
+      substituteInPlace $out/etc/bashrc \
+        --replace-fail "# projectDir=\"@PROJECT_DIR@\"" "projectDir=\"$out\""
+
+      substituteInPlace $out/etc/config.sh/settings \
+        --replace-fail "export FOAM_SRC=\"\$WM_PROJECT_DIR/src\"" "export FOAM_SRC=\"\$NIX_OPENFOAM_COM_DEV/src\"" \
+        --replace-fail "export FOAM_TUTORIALS=\"\$WM_PROJECT_DIR/tutorials\"" "export FOAM_TUTORIALS=\"\$NIX_OPENFOAM_COM_TUTORIALS/tutorials\""
+
+      substituteInPlace $out/wmake/makefiles/general \
+        --replace-fail "\$(WM_PROJECT_DIR)/src" "\$(NIX_OPENFOAM_COM_DEV)/src" \
+        --replace-fail "\$(WM_PROJECT_DIR)/applications" "\$(NIX_OPENFOAM_COM_DEV)/applications"
+
+      substituteInPlace $out/bin/foamTestTutorial \
+        --replace-fail "cp -f" "cp -f --no-preserve=mode" \
+        --replace-fail "cp -r \"\$FOAM_TUTORIALS/\$testdir\"/* \"\$TESTDIR\"/" " \
+          cp -r --no-preserve=mode \"\$FOAM_TUTORIALS/\$testdir\"/* \"\$TESTDIR\"/;
+          find \"\$FOAM_TUTORIALS/\$testdir\"/ -type f -executable | while read -r file; do \
+              chmod +x \"\$TESTDIR\"/\"\''${file#\"\$FOAM_TUTORIALS/\$testdir\"/}\"; \
+          done \
+        "
+
+      remove-references-to -t ${boost.dev} $out/etc/config.sh/* $out/wmake/scripts/*
+      remove-references-to -t ${boost} $out/etc/config.sh/* $out/wmake/scripts/*
+      remove-references-to -t ${fftw.dev} $out/etc/config.sh/* $out/wmake/scripts/*
+      remove-references-to -t ${fftw} $out/etc/config.sh/* $out/wmake/scripts/*
+      remove-references-to -t ${scotch_6.dev} $out/etc/config.sh/* $out/wmake/scripts/*
+      remove-references-to -t ${scotch_6} $out/etc/config.sh/* $out/wmake/scripts/*
+
+      grep -F -l WM_PROJECT_DIR "$out/bin/foam"* | while read -r program; do
+        wrapProgram "$program" \
+          --run "set +e; source \"$out/etc/bashrc\"; set -e"
+      done
+
+      echo "creating a bin of wrapped binaries from $out/platforms/$WM_OPTIONS/bin"
+      for program in "$out/platforms/$WM_OPTIONS/bin/"*; do
+        makeWrapper "$program" "$out/bin/''${program##*/}" \
+          --run "set +e; source \"$out/etc/bashrc\"; set -e"
+
+        makeWrapper "${mpi}/bin/mpirun" "$out/bin/''${program##*/}-mpi" \
+          --add-flags "-n \"\$(ls -d processor* | wc -l)\" \"$out/bin/''${program##*/}\" -parallel" \
+          --run "[ -r processor0 ] || { echo \"Case is not currently decomposed, see decomposePar documentation\"; exit 1; }" \
+          --run "set +e; source \"$out/etc/bashrc\"; set -e"
+      done
+    '';
+
+    disallowedReferences = [
+      boost.dev
+      scotch_6.dev
+      fftw.dev
+    ];
+
+    passthru =
+      let
+        openfoam = finalAttrs.finalPackage;
+      in
+      {
+        tests = callPackage ./tests.nix { inherit openfoam; };
+
+        mkExtension = callPackage ./mk-extension.nix { inherit openfoam stdenv mpi; };
+      };
+
+    meta = with lib; {
+      description = "Free, open source CFD software";
+      homepage = "https://develop.openfoam.com/Development/openfoam.git";
+      changelog = "https://www.openfoam.com/news/main-news/openfoam-${version}";
+      license = licenses.gpl3Only;
+      maintainers = with maintainers; [ razielgn ];
+      platforms = lib.platforms.linux;
+    };
+  }
+)
diff --git a/pkgs/by-name/op/openfoam-com/mk-extension.nix b/pkgs/by-name/op/openfoam-com/mk-extension.nix
new file mode 100644
index 000000000000..7c5bf655d0ff
--- /dev/null
+++ b/pkgs/by-name/op/openfoam-com/mk-extension.nix
@@ -0,0 +1,61 @@
+{
+  openfoam,
+  stdenv,
+  mpi,
+  makeWrapper,
+}:
+
+let
+  inherit (openfoam) pname version;
+in
+
+{ name, src }:
+
+stdenv.mkDerivation {
+  name = "${pname}-ext-${name}";
+
+  inherit src;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  configurePhase = ''
+    export NIX_OPENFOAM_COM_DEV=${openfoam.dev}
+
+    set +e
+    source ${openfoam}/etc/bashrc
+    set -e
+  '';
+
+  buildPhase = ''
+    export WM_NCOMPPROCS="$NIX_BUILD_CORES"
+
+    export FOAM_USER_APPBIN=$(pwd)/build/bin
+    export FOAM_USER_LIBBIN=$(pwd)/build/lib
+
+    mkdir -p build/bin
+    mkdir -p build/lib
+
+    wmake -j
+  '';
+
+  installPhase = ''
+    mkdir $out
+
+    cp -arv build/bin $out/bin
+    cp -arv build/lib $out/lib
+  '';
+
+  postFixup = ''
+    echo "creating a bin of wrapped binaries from $out/bin"
+
+    for program in "$out/bin/"*; do
+      makeWrapper "${mpi}/bin/mpirun" "$out/bin/''${program##*/}-mpi" \
+        --add-flags "-n \"\$(ls -d processor* | wc -l)\" \"$out/bin/''${program##*/}\" -parallel" \
+        --run "[ -r processor0 ] || { echo \"Case is not currently decomposed, see decomposePar documentation\"; exit 1; }" \
+        --run "set +e; source \"${openfoam}/etc/bashrc\"; set -e"
+
+      wrapProgram "$program" \
+        --run "set +e; source \"${openfoam}/etc/bashrc\"; set -e"
+    done
+  '';
+}
diff --git a/pkgs/by-name/op/openfoam-com/package.nix b/pkgs/by-name/op/openfoam-com/package.nix
new file mode 100644
index 000000000000..e1dc0141dd9b
--- /dev/null
+++ b/pkgs/by-name/op/openfoam-com/package.nix
@@ -0,0 +1 @@
+import ./2412.nix
diff --git a/pkgs/by-name/op/openfoam-com/test-ext/Make/files b/pkgs/by-name/op/openfoam-com/test-ext/Make/files
new file mode 100644
index 000000000000..0b46f9cdde70
--- /dev/null
+++ b/pkgs/by-name/op/openfoam-com/test-ext/Make/files
@@ -0,0 +1,3 @@
+foo.C
+
+EXE = $(FOAM_USER_APPBIN)/foo
diff --git a/pkgs/by-name/op/openfoam-com/test-ext/Make/options b/pkgs/by-name/op/openfoam-com/test-ext/Make/options
new file mode 100644
index 000000000000..5a16c271867c
--- /dev/null
+++ b/pkgs/by-name/op/openfoam-com/test-ext/Make/options
@@ -0,0 +1,9 @@
+EXE_INC = \
+    -I$(LIB_SRC)/meshTools/lnInclude \
+    -I$(LIB_SRC)/fvOptions/lnInclude \
+    -I$(LIB_SRC)/finiteVolume/lnInclude
+
+EXE_LIBS = \
+    -lfiniteVolume \
+    -lfvOptions \
+    -lmeshTools
diff --git a/pkgs/by-name/op/openfoam-com/test-ext/foo.C b/pkgs/by-name/op/openfoam-com/test-ext/foo.C
new file mode 100644
index 000000000000..c17df6794862
--- /dev/null
+++ b/pkgs/by-name/op/openfoam-com/test-ext/foo.C
@@ -0,0 +1,9 @@
+#include "fvCFD.H"
+
+int main(int argc, char *argv[]) {
+
+#include "setRootCase.H"
+#include "createTime.H"
+
+  Info << "Done." << endl;
+}
diff --git a/pkgs/by-name/op/openfoam-com/tests.nix b/pkgs/by-name/op/openfoam-com/tests.nix
new file mode 100644
index 000000000000..0bc24ebcdacf
--- /dev/null
+++ b/pkgs/by-name/op/openfoam-com/tests.nix
@@ -0,0 +1,88 @@
+{
+  testers,
+  runCommand,
+  openfoam,
+}:
+let
+  inherit (openfoam) pname version;
+
+  mkTutorialsTest =
+    { path }:
+    runCommand "${pname}-${version}-tutorials-${builtins.replaceStrings [ "/" ] [ "-" ] path}-test"
+      {
+        env = {
+          NIX_OPENFOAM_COM_TUTORIALS = "${openfoam.tutorials}";
+        };
+
+        meta.timeout = 300;
+      }
+      ''
+        ${openfoam}/bin/foamTestTutorial \
+          -parallel \
+          -output="$(mktemp -d)" \
+          "${path}" \
+          | tee run.log
+
+        grep "run: OK" run.log > /dev/null
+
+        touch $out
+      '';
+in
+{
+  version = testers.testVersion {
+    package = openfoam;
+    command = "simpleFoam -help";
+  };
+
+  tutorialsIncompressibleSimpleFoamPitzDaily = mkTutorialsTest {
+    path = "incompressible/simpleFoam/pitzDaily";
+  };
+
+  # uses scotch
+  tutorialsMeshBlockMeshSphere7 = mkTutorialsTest {
+    path = "mesh/blockMesh/sphere7";
+  };
+
+  # uses ptscotch
+  tutorialsIncompressiblePisoFoamLESMotorBikeMotorBike = mkTutorialsTest {
+    path = "incompressible/pisoFoam/LES/motorBike/motorBike";
+  };
+
+  # uses fftw
+  tutorialsIncompressiblePimpleFoamLESDecayIsoTurb = mkTutorialsTest {
+    path = "incompressible/pimpleFoam/LES/decayIsoTurb";
+  };
+
+  tutorialsMeshFoamyHexMeshSimpleShapes = mkTutorialsTest {
+    path = "mesh/foamyHexMesh/simpleShapes";
+  };
+
+  mkExtension =
+    let
+      fooExt = openfoam.mkExtension {
+        name = "foo";
+        src = ./test-ext;
+      };
+    in
+    runCommand "${pname}-${version}-mkExtension-test" { nativeBuildInputs = [ fooExt ]; } ''
+      mkdir system
+
+      cat <<EOT >> system/controlDict
+        FoamFile
+        {
+            version     2.0;
+            format      ascii;
+            class       dictionary;
+            object      controlDict;
+        }
+
+        deltaT 1;
+        writeFrequency 1;
+      EOT
+
+      foo | tee run.log
+      grep "Done." run.log > /dev/null
+
+      touch $out
+    '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16ebad70b3ff..8439bb34140c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18348,4 +18348,6 @@ with pkgs;
   rustdesk-flutter = callPackage ../by-name/ru/rustdesk-flutter/package.nix {
     flutter = flutter324;
   };
+
+  openfoam-com_2412 = callPackage ./../by-name/op/openfoam-com/2412.nix { };
 }
