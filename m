From: "Physics Enthusiast" <118960463+physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openmodelica: v1.18.0 -> v1.25.1
Date: Fri, 27 Jun 2025 02:05:56 +0000
Message-ID: <420403.patch.e524c2e8eb8d@nixpkgs.nixlore.dev>
In-Reply-To: <420403@nixpkgs.nixlore.dev>
References: <420403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420403/commits/e524c2e8eb8dbea8f8aeb3c46a047919e0bba34e
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openmodelica/mkderivation/default.nix     |  13 +-
 .../openmodelica/mkderivation/src-main.nix    |   6 +-
 .../misc/openmodelica/omcompiler/default.nix  |   7 +
 .../misc/openmodelica/omedit/default.nix      |  22 +-
 .../misc/openmodelica/omlibrary/default.nix   |  41 +-
 .../misc/openmodelica/omlibrary/fakegit.nix   |  55 --
 .../misc/openmodelica/omlibrary/src-libs.nix  | 510 +++---------------
 .../openmodelica/omlibrary/update-src-libs.sh |  27 +-
 .../openmodelica/omparser/Makefile.in.patch   |  22 -
 .../misc/openmodelica/omparser/build-dirs.txt |   3 +
 .../misc/openmodelica/omparser/default.nix    |  10 +-
 .../misc/openmodelica/omplot/default.nix      |  10 +-
 .../misc/openmodelica/omshell/default.nix     |   6 +-
 .../openmodelica/omsimulator/build-dirs.txt   |   5 +
 .../misc/openmodelica/omsimulator/default.nix |  33 +-
 15 files changed, 203 insertions(+), 567 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/openmodelica/omlibrary/fakegit.nix
 delete mode 100644 pkgs/applications/science/misc/openmodelica/omparser/Makefile.in.patch
 create mode 100644 pkgs/applications/science/misc/openmodelica/omparser/build-dirs.txt
 create mode 100644 pkgs/applications/science/misc/openmodelica/omsimulator/build-dirs.txt

diff --git a/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix b/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
index e1807fe82bd2..65bb706e2d02 100644
--- a/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
@@ -61,7 +61,16 @@ let
 
   # Simple to to m4 configuration scripts
   postPatch =
-    lib.optionalString ifDeps ''
+    ''
+      sed -i '/OM_USE_CCACHE/s|ON|OFF|g' CMakeLists.txt
+      #patch refs to $HOME and patch out the check against MODELICAPATH
+      #these must be done in omc rather than omlibrary since omc contains PackageManagement.mo
+      sed -i OMCompiler/Compiler/Script/PackageManagement.mo -e '
+        s|listMember(userLibraries.*|true then|g
+        s|getInstallationCachePath()|getCachePath()|g
+      '
+    ''
+    + lib.optionalString ifDeps ''
       sed -i ''$(find -name omhome.m4) -e 's|if test ! -z "$USINGPRESETBUILDDIR"|if test ! -z "$USINGPRESETBUILDDIR" -a -z "$OMHOME"|'
     ''
     + appendByAttr "postPatch" "\n" pkg;
@@ -115,7 +124,7 @@ stdenv.mkDerivation (
       ;
 
     src = fetchgit (import ./src-main.nix);
-    version = "1.18.0";
+    version = "1.25.1";
 
     nativeBuildInputs = getAttrDef "nativeBuildInputs" [ ] pkg ++ [
       autoconf
diff --git a/pkgs/applications/science/misc/openmodelica/mkderivation/src-main.nix b/pkgs/applications/science/misc/openmodelica/mkderivation/src-main.nix
index 1ab8d9390db3..169c0f51dfe9 100644
--- a/pkgs/applications/science/misc/openmodelica/mkderivation/src-main.nix
+++ b/pkgs/applications/science/misc/openmodelica/mkderivation/src-main.nix
@@ -1,7 +1,7 @@
 {
   url = "https://github.com/OpenModelica/OpenModelica/";
-  rev = "49be4faa5a625a18efbbd74cc2f5be86aeea37bb";
-  sha256 = "0klqiy4sdizl1djb9hb0arcvfcjz2mmnakrjx81mmxcbr8yq2016";
+  rev = "66757f39f530bc032d5c1a71c105bd568207444a";
+  sha256 = "1b6nbakh5iyasc068bkd6k8crwbpvl84rah64gr0b16vh9yppgyn";
   fetchSubmodules = true;
 }
-# Update with: nix run -f ./nixpkgs/default.nix nix-prefetch-git -c nix-prefetch-git 'https://github.com/OpenModelica/OpenModelica/' 'v1.18.0' --fetch-submodules
+# Update with: nix shell -f ./nixpkgs/default.nix nix-prefetch-git -c nix-prefetch-git 'https://github.com/OpenModelica/OpenModelica/' 'v1.22.3' --fetch-submodules
diff --git a/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix b/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix
index 3d0891648267..20eb96adaf33 100644
--- a/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix
@@ -7,6 +7,7 @@
   jre8,
   blas,
   lapack,
+  boost,
   curl,
   readline,
   expat,
@@ -53,6 +54,12 @@ mkOpenModelicaDerivation (
                  /^\s*ar / s/ar /${stdenv.cc.targetPrefix}ar /
                  /^\s*ranlib/ s/ranlib /${stdenv.cc.targetPrefix}ranlib /' \
           $(find ./OMCompiler -name 'Makefile*')
+
+      # Fixes https://github.com/OpenModelica/OpenModelica/issues/7064
+      sed -i 's|LIBRARY DESTINATION \''${CMAKE_INSTALL_LIBDIR}|LIBRARY DESTINATION lib2|g' \
+          ./OMCompiler/3rdParty/libzmq/CMakeLists.txt
+      # Fixes https://github.com/OpenModelica/OpenModelica/issues/10982
+      sed -i 's|@BOOSTHOME@|${boost.dev}/include|g' $(find ./OMCompiler -name 'Makefile*')
     '';
 
     env.CFLAGS = toString [
diff --git a/pkgs/applications/science/misc/openmodelica/omedit/default.nix b/pkgs/applications/science/misc/openmodelica/omedit/default.nix
index f0fc12f0a72b..7a230419409c 100644
--- a/pkgs/applications/science/misc/openmodelica/omedit/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omedit/default.nix
@@ -4,7 +4,7 @@
   qmake,
   qtbase,
   qttools,
-  qtwebkit,
+  qtwebengine,
   qtxmlpatterns,
   binutils,
   wrapQtAppsHook,
@@ -33,7 +33,7 @@ mkOpenModelicaDerivation {
   ];
 
   buildInputs = [
-    qtwebkit
+    qtwebengine
     openscenegraph
     qtxmlpatterns
     binutils
@@ -41,6 +41,24 @@ mkOpenModelicaDerivation {
 
   postPatch = ''
     sed -i ''$(find -name qmake.m4) -e '/^\s*LRELEASE=/ s|LRELEASE=.*$|LRELEASE=${lib.getDev qttools}/bin/lrelease|'
+
+    #remove remnants of qtwebkit
+    sed -i OMEdit/OMEdit.config.pre.pri -e '
+      s|webkit|webengine|g
+    '
+    sed -i OMEdit/OMEditGUI/OMEditGUI.pro -e '
+      s|webkit|webengine|g
+    '
+    sed -i OMEdit/OMEdit.config.pre.pri -e '
+      s|webkit|webengine|g
+      s|OM_HAVE_PTHREADS|OM_HAVE_PTHREADS OM_OMEDIT_ENABLE_QTWEBENGINE|
+    '
+    # here, the build system seems to assume that the current OPENMODELICAHOME is a subdirectory of the source
+    # directory. Our packaging of Openmodelica breaks this assumption, so point OMEditLIB.pro towards the correct
+    # source dir.
+    sed -i OMEdit/OMEditLIB/OMEditLIB.pro -e '
+      s|$$OPENMODELICAHOME/\.\.|$$PWD/../..|g
+    '
   '';
 
   dontUseQmakeConfigure = true;
diff --git a/pkgs/applications/science/misc/openmodelica/omlibrary/default.nix b/pkgs/applications/science/misc/openmodelica/omlibrary/default.nix
index 64479fb90969..118c9866d31e 100644
--- a/pkgs/applications/science/misc/openmodelica/omlibrary/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omlibrary/default.nix
@@ -1,34 +1,37 @@
 {
   lib,
-  stdenv,
-  fetchgit,
-  bash,
+  fetchzip,
+  zip,
   openmodelica,
   mkOpenModelicaDerivation,
 }:
 let
-  fakegit = import ./fakegit.nix {
-    inherit
-      lib
-      stdenv
-      fetchgit
-      bash
-      ;
-  };
+  # The openmodelica package cache only takes correctly named zip files
+  fetchzipRepack = r: ''
+    ln -s "${fetchzip (builtins.removeAttrs r [ "folderName" ])}" "${r.folderName}"
+    ${zip}/bin/zip -0 -r $out/.openmodelica/cache/$(basename ${r.url}) "${r.folderName}"
+  '';
 in
 mkOpenModelicaDerivation {
   pname = "omlibrary";
   omdir = "libraries";
-  omtarget = "omlibrary-all";
+  omtarget = "omlibrary";
   omdeps = [ openmodelica.omcompiler ];
 
-  postPatch = ''
-    patchShebangs --build libraries
-    cp -fv ${fakegit}/bin/checkout-git.sh libraries/checkout-git.sh
-
-    # The EMOTH library is broken in OpenModelica 1.17.0
-    # Let's remove it from targets.
-    sed -i -e '/^OTHER_LIBS=/ s/EMOTH //' libraries/Makefile.libs
+  postPatch = with openmodelica; ''
+    sed -i libraries/Makefile -e '
+      s|../../build/bin/omc|${omcompiler}/bin/omc|
+      s|../build/bin/omc|${omcompiler}/bin/omc|
+      s|cp index.json.*|cp -f index.json $(out)/.openmodelica/libraries/index.json|
+      s|cp install-index.json.*|cp -f install-index.json $(out)/.openmodelica/libraries/index.json|
+      s|installing/.openmodelica/cache|$(out)/.openmodelica/cache|
+    '
+    export HOME=$out
+    sed -i libraries/install-index.mos -e 's|OpenModelica.Scripting.cd()|getEnvironmentVar("out")|g'
+    sed -i libraries/index.mos -e 's|OpenModelica.Scripting.cd()|getEnvironmentVar("out")|g'
+    mkdir -p $out/.openmodelica/libraries
+    mkdir -p $out/.openmodelica/cache
+    ${lib.concatMapStrings fetchzipRepack (import ./src-libs.nix)}
   '';
 
   meta = with lib; {
diff --git a/pkgs/applications/science/misc/openmodelica/omlibrary/fakegit.nix b/pkgs/applications/science/misc/openmodelica/omlibrary/fakegit.nix
deleted file mode 100644
index b0509a8e97a9..000000000000
--- a/pkgs/applications/science/misc/openmodelica/omlibrary/fakegit.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  bash,
-}:
-let
-  mkscript = path: text: ''
-    mkdir -pv `dirname ${path}`
-    cat > ${path} <<"EOF"
-    #!${bash}/bin/bash
-    ME=$(basename ${path})
-    ${text}
-    EOF
-    sed -i "s@%out@$out@g" ${path}
-    chmod +x ${path}
-  '';
-
-  hashname =
-    r:
-    let
-      rpl = lib.replaceStrings [ ":" "/" ] [ "_" "_" ];
-    in
-    (rpl r.url) + "-" + (rpl r.rev);
-
-in
-stdenv.mkDerivation {
-  name = "fakegit";
-
-  buildCommand = ''
-    mkdir -pv $out/repos
-    ${lib.concatMapStrings (
-      r: "cp -r ${fetchgit r} $out/repos/${hashname r}\n"
-    ) (import ./src-libs.nix)}
-
-    ${mkscript "$out/bin/checkout-git.sh" ''
-      if test "$#" -ne 4; then
-        echo "Usage: $0 DESTINATION URL GITBRANCH HASH"
-        exit 1
-      fi
-      DEST=$1
-      URL=`echo $2 | tr :/ __`
-      GITBRANCH=$3
-      REVISION=$4
-
-      REVISION=`echo $REVISION | tr :/ __`
-
-      rm -rf $DEST
-      mkdir -pv $DEST
-      echo "FAKEGIT cp -r %out/repos/$URL-$REVISION $DEST" >&2
-      cp -r %out/repos/$URL-$REVISION/* $DEST
-      chmod u+w -R $DEST
-    ''}
-  '';
-}
diff --git a/pkgs/applications/science/misc/openmodelica/omlibrary/src-libs.nix b/pkgs/applications/science/misc/openmodelica/omlibrary/src-libs.nix
index 18491010d807..ee24090b0ff3 100644
--- a/pkgs/applications/science/misc/openmodelica/omlibrary/src-libs.nix
+++ b/pkgs/applications/science/misc/openmodelica/omlibrary/src-libs.nix
@@ -1,476 +1,116 @@
 [
   {
-    url = "https://github.com/modelica-3rdparty/AdvancedNoise.git";
-    rev = "5ce57acd279dadd0d25b76a6b02d3f9e9d061246";
-    sha256 = "07jjbj0y6bak269md3xniqb5lgc33m92ar5qixqxj5yxdjaahfs2";
-    fetchSubmodules = true;
+    url = "https://build.openmodelica.org/libraries/SiemensPower/SiemensPower-2.2.zip";
+    sha256 = "1yh6hjibkhhs763m63856wib4hp1kka5inq1hwy38613kmmkbczf";
+    folderName = "SiemensPower 2.2";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/RWTH-EBC/AixLib.git";
-    rev = "65e49ddf5c935846888a61aa303e52c909619079";
-    sha256 = "18xn8j3x3j4x9bpjgqnq0b6p3yzzsg5n62fv1ldqbbjcmi0vimd5";
-    fetchSubmodules = true;
+    url = "https://build.openmodelica.org/libraries/SiemensPower/SiemensPower-OMCtest.20150519.zip";
+    sha256 = "1lb8ha7psy04jzkarpdr7487wbp9zhphab76n8axpx2isszngx2h";
+    folderName = "SiemensPower OMCtest";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/RWTH-EBC/AixLib.git";
-    rev = "v0.4.0";
-    sha256 = "0dw34mjq29n55xh51g1c9a9d0d8gbpn16gj309dfxn4v2hbnfvzx";
-    fetchSubmodules = true;
+    url = "https://build.openmodelica.org/libraries/ThermoSysPro/ThermoSysPro-3.2.zip";
+    sha256 = "177is2572knacvfpv0lmlmfzwsyjx9g6nrnrh4gljq0hlzgkws7j";
+    folderName = "ThermoSysPro 3.2";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/modelica-3rdparty/AlgebraTestSuite.git";
-    rev = "b937e1a7f447138c59abec9b2092f84f16bf02e8";
-    sha256 = "0406inasx61dk7vcnziiyhxkna7g61a5hn0znnbxj817hz6q11zn";
-    fetchSubmodules = true;
+    url = "https://github.com/OpenModelica/BioChem/archive/b5f3cb999f3cfad2bbb6fb429b496f61ecf2f628.zip";
+    sha256 = "0b46hi39ip5b37ihvxb1kmp7nk73330clynasgyqvyyz5ad5xyg6";
+    folderName = "BioChem-b5f3cb999f3cfad2bbb6fb429b496f61ecf2f628";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/modelica-3rdparty/ApproxSpline.git";
-    rev = "28420f5c1a88c9cd069defbd8c05e4a78a090675";
-    sha256 = "07gpyi2brj5zpvrlsnflqjnhbrgxvpqbdshp8lp4lh9mnj5jv95d";
-    fetchSubmodules = true;
+    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/06af0578789283267a4089fffd8f2fb302e0405a.zip";
+    sha256 = "0x7s30rkr813xp3g7r2dkj3qqkxh8zz147gcd6kk9609c47c052h";
+    folderName = "OpenModelica-ModelicaStandardLibrary-06af0578789283267a4089fffd8f2fb302e0405a";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/OpenModelica/BioChem.git";
-    rev = "v1.0.2";
-    sha256 = "037bvj2lqrslg8k5r0rjgdzccslj9bj25b55k4g440vabm5p05qm";
-    fetchSubmodules = true;
+    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/34fe8cf3c7127ae09ca5f41e26b48fb6044e1e34.zip";
+    sha256 = "18kgc83dwgv6gcbpnp51swsylqyhq6ghviflw615d9939w3m1wr5";
+    folderName = "OpenModelica-ModelicaStandardLibrary-34fe8cf3c7127ae09ca5f41e26b48fb6044e1e34";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/modelica-3rdparty/BondGraph.git";
-    rev = "20c23e60d12989bd4668ccac47659d82d39d29cc";
-    sha256 = "0yrkk708v4bvf423xb4zgpmnaj8qhq5primdg758ayddgli23wa9";
-    fetchSubmodules = true;
+    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/74d056ef1b4a89463408ba70fc4ea4db83a6296f.zip";
+    sha256 = "0pnkw5xaq6kz1ixyas4gjmiw84qs6l9wa3g4s2lb5jc36clf1f10";
+    folderName = "OpenModelica-ModelicaStandardLibrary-74d056ef1b4a89463408ba70fc4ea4db83a6296f";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/modelica-3rdparty/BrineProp.git";
-    rev = "834fb3519ca8f89efe268582d39d00a7c3991150";
-    sha256 = "1iwqh4kr36wgxc0gci63gdgbqln2sap1w4bkydk1vkss2s302lg4";
-    fetchSubmodules = true;
+    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/8b7bcac13161a52955ac5a5a92b77b705f8e19f2.zip";
+    sha256 = "0mj89gx1876rmh2gasvfwmiakr0z67fbi9xdiilc9s2iih6fvaaq";
+    folderName = "OpenModelica-ModelicaStandardLibrary-8b7bcac13161a52955ac5a5a92b77b705f8e19f2";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/EDF-TREE/BuildSysPro.git";
-    rev = "v3.3.0";
-    sha256 = "1cvcany3q9p1xndarxa2d8mmqxdnqk22476q8l61nayz5qy25x61";
-    fetchSubmodules = true;
+    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/9578058eff7a3a3d953a37d190a9bafa4e77092e.zip";
+    sha256 = "171qkfmkmj9i0irxilfq0fjl3wmwlswavw16vvn2dkd8y8j46y47";
+    folderName = "OpenModelica-ModelicaStandardLibrary-9578058eff7a3a3d953a37d190a9bafa4e77092e";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/modelica-3rdparty/BuildingControlLib.git";
-    rev = "v1.0.0";
-    sha256 = "0ckdxway0m755mbrl94k4458sijzgknlzsrf7xs5bjymxchm8r2m";
-    fetchSubmodules = true;
+    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/c1feaafc23b4a122d20966109d76efd4f8853c58.zip";
+    sha256 = "0b4v0nm7ssa54lpw6lvva9c6apqggr8r4rb1yc97v8y5an2a821s";
+    folderName = "OpenModelica-ModelicaStandardLibrary-c1feaafc23b4a122d20966109d76efd4f8853c58";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/modelica-3rdparty/BuildingSystems.git";
-    rev = "c3070d48015ee75c1577f349cb388a498bef7270";
-    sha256 = "0r876wm6f1xx4cli1lqlylpl3zgaddmy06hcafbnzry9j38vbz4y";
-    fetchSubmodules = true;
+    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/e68d7a0317c565ee00c1b8d44c527979ea0304bf.zip";
+    sha256 = "0dsw2vm1s158vnyrjwsql19gjr9xz5yky9fxxl0m1v0b5p9i43wi";
+    folderName = "OpenModelica-ModelicaStandardLibrary-e68d7a0317c565ee00c1b8d44c527979ea0304bf";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/lbl-srg/modelica-buildings.git";
-    rev = "v6.0.0";
-    sha256 = "0rnnk1clji0myzr7adggki6knbl6v8381vwnqgiz8mkxbmzdwm4f";
-    fetchSubmodules = true;
+    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary/archive/fad7348c3ee4dae4cf0d762e3153c1336f4e0878.zip";
+    sha256 = "0x0wd1cbdkxkxs3sy7xz7rsi3d6nl6n2jzrg6pnp8jfhi27hm2az";
+    folderName = "OpenModelica-ModelicaStandardLibrary-fad7348c3ee4dae4cf0d762e3153c1336f4e0878";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/lbl-srg/modelica-buildings.git";
-    rev = "v7.0.0";
-    sha256 = "04n04pp4zvyg8n8h7h79c3wyk7lmn940mh7qzs0lv76g1ybypnlz";
-    fetchSubmodules = true;
+    url = "https://github.com/casella/ScalableTestSuite/archive/e6dcfb489b7e2d07198d93f00858459aa0611267.zip";
+    sha256 = "15136h5pmm69yafdgjqx8677dzb532k4s0bkk7ddsjhbrlj6smjc";
+    folderName = "ScalableTestSuite-e6dcfb489b7e2d07198d93f00858459aa0611267";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/modelica-3rdparty/Chemical.git";
-    rev = "5645573fced862430b7b598b4d7ec1a39c7aa0fa";
-    sha256 = "1kh7kpmjfz55pb8553srlnrh8l00nw21xf5mjzh7nx9b1rndnmyg";
-    fetchSubmodules = true;
+    url = "https://github.com/casella/ThermoPower/archive/133554afb8e79a959eeea0b6cddf811f87d681f5.zip";
+    sha256 = "00alccgmhvggc7srrd1jpr84syj7la9jwbfqw1zs248s6gsxyvdf";
+    folderName = "ThermoPower-133554afb8e79a959eeea0b6cddf811f87d681f5";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/modelica-3rdparty/DeployStructLib.git";
-    rev = "v1.0";
-    sha256 = "1k4zw9lnd0javw4zigxc15l58yf7xdz36b7808g65qxy89w6ksr2";
-    fetchSubmodules = true;
+    url = "https://github.com/modelica-3rdparty/Modelica_DeviceDrivers/archive/61247667adad45a1b769bfa0cd5011e33eafa513.zip";
+    sha256 = "0hxw26c6z516slnv8nwxjkf74ld4zs2m8rfyjvzhiazxsr90hbln";
+    folderName = "Modelica_DeviceDrivers-61247667adad45a1b769bfa0cd5011e33eafa513";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/modelica-3rdparty/DisHeatLib.git";
-    rev = "b11f53379c122870a52f2da9b1705d2c911cd21d";
-    sha256 = "1vm96a4z0b40r0nisxrrzyvan4yphjdkx4ad655phva2636xb5rr";
-    fetchSubmodules = true;
+    url = "https://github.com/modelica-3rdparty/PowerSystems/archive/07b5d32cc291e2397becd2f97351c0bc1a375d54.zip";
+    sha256 = "0b1y5zkgm6a8myfhjsdvfcfyiwackfvidiy9pdiiixp7dklc4slb";
+    folderName = "PowerSystems-07b5d32cc291e2397becd2f97351c0bc1a375d54";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/AHaumer/DriveControl.git";
-    rev = "b7233fd97a92867bb4ec2c3647c7f7e888398644";
-    sha256 = "0nyp1n8wrkjzfypsmjjzac0g9p4wbc1cxxr040fj20bqdg9l3h1b";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/christiankral/ElectroMechanicalDrives.git";
-    rev = "v2.2.0";
-    sha256 = "0012phmn1y9fgpph45lwbjk0yhm5czidf2z6khm8lddvk93wf31b";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/ExternData.git";
-    rev = "v2.5.0";
-    sha256 = "19dsyq1mk5vl54fqaffzqafm5w94l011cy7pg16c7i933dbqnkki";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica/ExternalMedia.git";
-    rev = "6138312c96142ff3c01190147e6277991bfa2fca";
-    sha256 = "1d9g2hbdvgz13j7kdi1kglkkllj9f00x3dwdp5piyypvs464jsn5";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/ExternalMemoryLib.git";
-    rev = "6488d5815bda23c665123baa916789e283e16d2c";
-    sha256 = "06y1i5w690b3b9x23nzls8y67fl7yd7bn4xl5j0dmyi4qx33aqda";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/FMITest.git";
-    rev = "a67a276083f4010b249802ad8fc70dc30c09adfd";
-    sha256 = "0mg8jlvlwql2nsjiy7c3rdibv73bkfk149ac0450d5pc0hfn9mln";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/FailureModes.git";
-    rev = "v1.2.1";
-    sha256 = "1z8bwrld1rkydgssab5gnrd76frrbky8qxi1lvlaf2jidj6bzn1l";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/FaultTriggering.git";
-    rev = "v0.6.6";
-    sha256 = "0a08yyrbg4a49s0bgqgyds6pidx9xr47yspvl9bdak1mq34qibip";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/FeedDriveLibrary.git";
-    rev = "1.0.1";
-    sha256 = "15fi9dj6zgl0fr90cwxqjbpphj0dwrrmk74hf25j6zd85w2ycqdz";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/DLR-SR/FractionalOrder.git";
-    rev = "99918820e346c362c3ad52d782c8215e5deeac4c";
-    sha256 = "1pycss6fqh86frfdbdfffjhaz09fz1558f9azgckhf8drx6ry1qs";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/Greenhouses-Library.git";
-    rev = "89ae0e8097eb0751abce2013d304fa5f9c09b885";
-    sha256 = "1q77xj6aysqsn3d7kjmcq7dihbw18iqm35ifzdi75xgf3cgwla4f";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/christiankral/HanserModelica.git";
-    rev = "v1.1.0";
-    sha256 = "0zwkrhg2y42m18p4z51izrickiv1vikgz0z7fpjia4dbppckav8i";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/HelmholtzMedia.git";
-    rev = "3b4a4bca94d388744b2d045344ea2f9b0b4d405b";
-    sha256 = "17fzpan89075vb5vbhw5ylgxcdsmj2vjnmmka7cgzh06izb69nvh";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/ibpsa/modelica-ibpsa.git";
-    rev = "v3.0.0";
-    sha256 = "0xwgfndlw76zfmiiqadl85l9na9igsqlmfcawx526sdw2lhhgics";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/open-ideas/IDEAS.git";
-    rev = "v2.1.0";
-    sha256 = "0xp0zg6ib5536d5vl361lsn5w5faqdf6djhcmfxns629wjima8rn";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/IndustrialControlSystems.git";
-    rev = "v1.1.0";
-    sha256 = "1nvgx94iy1pws0768anrl7ssjlzslb5mbp21j7xvf6wpqfmj0npc";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/christiankral/KeyWordIO.git";
-    rev = "v0.9.0";
-    sha256 = "10kvj6zn2r6m3403ja8nkkxbfcchkz0pfk3g70ibr76zivxb5nim";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/FishSim/LibRAS.git";
-    rev = "fca9de50a484a2213f3ca1b39e275c237c471688";
-    sha256 = "0w1c87sifq8klq0f2l70qxjrlvahyxy1cx9rln80rni4d427yc1k";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/LinearMPC.git";
-    rev = "v1.0";
-    sha256 = "1crj60i5f33l9pgip0xbv6ankcga7px0644cj7c2wnzn1fjmn2k8";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/looms-polimi/MEV.git";
-    rev = "v1.0.1";
-    sha256 = "1a7ih9lc01wzaq8a8aznggpi4aqnczyzq49q5hc4fqvmfwl7l0j3";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/ModPowerSystems.git";
-    rev = "df3afce27d5e935c4111f392275744a655abe216";
-    sha256 = "1b1fikm92lv6gj82imka3hxbjwv04i4h33y69yhcxdpqa6z6hm4z";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary.git";
-    rev = "4a91d52248b0f17415bba1d58881fc730bd94215";
-    sha256 = "19caxz6hvlrsls3b2387a24zwwnykbb138jpb42gwpy8jlh93yzi";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/OpenModelica/OpenModelica-ModelicaStandardLibrary.git";
-    rev = "cab27240a4a3ed4ea137226f056bbc0d79543f7a";
-    sha256 = "06y911i2hs7hg4ykhb8wngvxhwnaww8rsakwa7ssd047a7glzsb0";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/Modelica-Arduino.git";
-    rev = "v0.1.0";
-    sha256 = "1n34dksqhrn1synv2mp2ifk4dxyhp15f5v1jb1b3dbw9n19951qb";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/Modelica-GNU_ScientificLibrary.git";
-    rev = "9235ab28bdd7f0fe3e7abba48af53d73332858ec";
-    sha256 = "168g9gg12lfa863ifs41bnx6yd0yyjnal6986dgpm51dj5arw6id";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/Modelica-MVEM.git";
-    rev = "v1.0.1";
-    sha256 = "1p68691dnl06lgwm4bl9g036brn4vl7m5x3gq4rxc291339frixk";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/ModelicaADS.git";
-    rev = "v1.0.1";
-    sha256 = "0fhxrl07d7v3wa79d30psm1gxydc0p7s2akfirdx6dai0633skp9";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/xogeny/ModelicaBook.git";
-    rev = "v0.6.0";
-    sha256 = "0yqbll6p738yvpi1x11cjngpz2glda07mljrkjlm23p7l53x63dc";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-compliance/compliance.git";
-    rev = "8a91e75d8a26acc4de30fc0e5d5e9db83c970bd6";
-    sha256 = "1cym1wlgsvfrryq8zqzzrgs4wam1l7pc20q07hk3d615nhq21lg6";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/ModelicaDFR.git";
-    rev = "37a441934d05330cf3d13e9ec551954d27eca84c";
-    sha256 = "13rpcs8cl9x15vi655150zmhmg1iaxpzvxrl3rqif46zpl5dhlj2";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica/Modelica_DeviceDrivers.git";
-    rev = "v1.8.2";
-    sha256 = "16c0p9zn0qrraz59ivinibmikdd251plm1vqngznzhksjwvz6bja";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica/Modelica_LinearSystems2.git";
-    rev = "v2.3.5";
-    sha256 = "0rzicynqgayydxqynnairxk7ybg4alv1xnfz8cgkrpicl2g9bacg";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/Modelica_Requirements.git";
-    rev = "a427b5cb7997e9036c577d219e6b8a5d0c28389a";
-    sha256 = "1ihx46kifnfi9kw1g8nmd9sarl766whbzdk6a44alczsya4gg45k";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica/Modelica_Synchronous.git";
-    rev = "c8350276bfd945086962cf4150ba941b9c57ed13";
-    sha256 = "12ad7fpjy50ky3lvl65r9d5xvlzvw5yqdnbp4rsgl3qw7s3wrmja";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/jwindahlModelon/MultiPhaseMixtureMedia.git";
-    rev = "0bda0c58af6384f8e0edf7aa7520afb369af3e38";
-    sha256 = "11bqm69504bh4h05dxlwdmjfxwls06mr49cz47kl8jmrygkfi4i2";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/OpenIPSL/OpenIPSL.git";
-    rev = "v1.5.0";
-    sha256 = "09xrcz0rdxdy220ki5zyl7920y0a4lg24p0aibna4ad15vszhhwj";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/Optimisers.git";
-    rev = "e33c69edaad6dad8029167b0ca00533964a6fe37";
-    sha256 = "0hcxsrr2n4fzaxdjvgvqayz38kpfk86cclvg5pzcfmjc5bznb8bs";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/lochel/PNlib.git";
-    rev = "059545d48dd9ceeccfa3b4e47689ec8dd334dcd8";
-    sha256 = "1a0hxkgsi4klw9c8zav1dy2p1c85ald29gx82hfacwv55xl9f127";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/PVSystems.git";
-    rev = "v0.6.2";
-    sha256 = "0vcgvdaqfbn46lpzk0kvsif3d55wf8yzhkbdpf5zv04kv7zw25w9";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/PhotoVoltaics.git";
-    rev = "v1.6.0";
-    sha256 = "0zqx77z217iln3vfxn2v3c2jl0jz5kgcd96ylvimjnwr30mxr09n";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/MarekMatejak/Physiolibrary.git";
-    rev = "v2.3.1";
-    sha256 = "0nxfw63m278gaff18zz29n2s1vk4kwdbv2qvbjmcq86fl1i5b3bg";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/Physiomodel.git";
-    rev = "v1.0.0";
-    sha256 = "1sdhv5qgjqv3zdq57pkkrh04ainwv9n5zqd8mb9a3ybjmwdjf6f9";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/dzimmer/PlanarMechanics.git";
-    rev = "55224a9e76de8aa7f708236bd4d7dee624ecba50";
-    sha256 = "0hf7vi44adss86x5ahk5if7bdjgw773d8mb3d8ianq12g8azycyd";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/PowerGrids/PowerGrids.git";
-    rev = "v1.0.0";
-    sha256 = "06bx8mqvmizhfwg99djdfgh2mblc4wzmg0zq4ilrp586jwfninmz";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica/PowerSystems.git";
-    rev = "v1.0.0";
-    sha256 = "1xwhwich7gi6vl33zl2r78xdjklchgkjcnvww6390j20l1wjznkn";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica/PowerSystems.git";
-    rev = "f0721333f4875143565147a7d043bee1c300873b";
-    sha256 = "0gbvx0gzf3akb0w7yvdxfq2y4ps91cy5b93iwnvnw7652x716813";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/RealTimeCoordinationLibrary.git";
-    rev = "v1.0.2";
-    sha256 = "0ch4la04hm059ii5wzph9gsbvqhnfqrvvpqi57qn27bm10c4la0m";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/casella/ScalableTestSuite.git";
-    rev = "v1.11.5";
-    sha256 = "0bhj1q9b8d29nrbr253zszy1w1yvyizvyr3law1pqjj6mhbqmg4i";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/Servomechanisms.git";
-    rev = "3bf82ba5d3f31b4a0ae05f99ae690037358e153e";
-    sha256 = "1swka7d58wkg5pqv59lqgfi7gv6rg5vra4j6r76pn9czx9ddal8w";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/SolarTherm/SolarTherm.git";
-    rev = "203fb5af3b95c731c7fcbe2833d51fd420e80796";
-    sha256 = "1bh4y4igzd0k59xm8j14p52gnlbwkiwwy6bhhyarpr361yrchn33";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/Soltermica.git";
-    rev = "9f7224bd89335f95dffe1ccdaa094df5a3279fdf";
-    sha256 = "1bif3cnwjas6x7b8ahwkm7dbrqrfdqwwa26zmdc6zrpfncl3kqd0";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/SystemDynamics.git";
-    rev = "2f6bd9382c5aac2aff9148cd9113a418767734b6";
-    sha256 = "0ii2mj6ngwjir3gzyad8wsj86pvd6wzal91nz2y7gzwj1djchb3x";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/thom-marx/ThermalSeparation.git";
-    rev = "ffa0495ba829ecab105be4bfb3b7652625ec9c03";
-    sha256 = "1czm97bcrpp2jv0a0kd31a929wqlrlzdhdxvyy4w499dn20jzv1l";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/casella/ThermoPower.git";
-    rev = "650be2c8cbd5abc3535e92b865e509073afc8aeb";
-    sha256 = "08ijrx8xw43dadz5s3kiwa17ax9faq2wyq9gm0vlz9ddbkj0hcaq";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://openmodelica.org/git/ThermoSysPro.git";
-    rev = "db81ae1b5a6a85f6c6c7693244cafa6087e18ff5";
-    sha256 = "12fsf0xxxc1ja6vmm9ff85f8j5sg1lb7w4g57s2w3fkf4d3a7d0c";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://openmodelica.org/git/ThermoSysPro.git";
-    rev = "5cef9acb4dedf8af6f4638a4448f08a544ebd30b";
-    sha256 = "0ihnz1s4rs42yis9zym9nw29ia2lqz2yx2wblc50p6f221w7q78s";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/lenaRB/VVDRlib.git";
-    rev = "eae4981674642eddffc7f2aa3690320fcaddee0e";
-    sha256 = "0qxxk2xlas5mqyc1h8ndic208qj1sm5mr5y8664kv3py7i8jdqi4";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica/VehicleInterfaces.git";
-    rev = "v1.2.5";
-    sha256 = "044k17cpc88wprrvw03p6crm6dy6x9a6xj5104d5nln71lqz5sdq";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/WasteWater.git";
-    rev = "v2.1.0";
+    url = "https://github.com/modelica-3rdparty/WasteWater/archive/b177accad1843da8d257cfa2aee510d7e45105ce.zip";
     sha256 = "1dxr4m9j7b5266daj4klbrhvnkqr73sximdw9bk9v5qf0s28li99";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/WindPowerPlants.git";
-    rev = "v1.2.0";
-    sha256 = "1lyrqwsb6sm1wc7vlj72zk5cpjhhzh27fviiqayddqy2b903xish";
-    fetchSubmodules = true;
+    folderName = "WasteWater-b177accad1843da8d257cfa2aee510d7e45105ce";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/modelica-3rdparty/ipsl.git";
-    rev = "v1.1.1";
-    sha256 = "1w2iah8c5d8n01wmxydjk0rrcxh88g8yjy2zmv403azcccq7byzp";
-    fetchSubmodules = true;
-  }
-  {
-    url = "https://github.com/modelica-3rdparty/netCDF-DataReader.git";
-    rev = "v2.5.0";
-    sha256 = "1pd5xf5bgz010lryv8bj6lvlfqn9p184csiffwj8icx7rycnlcqb";
-    fetchSubmodules = true;
+    url = "https://github.com/modelica/Modelica-Compliance/archive/8a91e75d8a26acc4de30fc0e5d5e9db83c970bd6.zip";
+    sha256 = "1cym1wlgsvfrryq8zqzzrgs4wam1l7pc20q07hk3d615nhq21lg6";
+    folderName = "Modelica-Compliance-8a91e75d8a26acc4de30fc0e5d5e9db83c970bd6";
+    stripRoot = true;
   }
   {
-    url = "https://github.com/joewa/open-bldc-modelica.git";
-    rev = "58a83b5b36f267613de4676c95163489b1ddc2e7";
-    sha256 = "0wf6dn64d2psv9b3xg5227vzpk109r3dqzi4m2wwhrilaxs3v004";
-    fetchSubmodules = true;
+    url = "https://github.com/modelica/Modelica_Synchronous/archive/477faa09dcd89b98a8728dbdb2c2efc46ec1a4a8.zip";
+    sha256 = "1s1dwzk4dvbjz1jxh9h5czg6zkr27v35dqlryhfw95fy6m62kd9a";
+    folderName = "Modelica_Synchronous-477faa09dcd89b98a8728dbdb2c2efc46ec1a4a8";
+    stripRoot = true;
   }
 ]
diff --git a/pkgs/applications/science/misc/openmodelica/omlibrary/update-src-libs.sh b/pkgs/applications/science/misc/openmodelica/omlibrary/update-src-libs.sh
index b8f2e95923b5..d13c91191ae4 100755
--- a/pkgs/applications/science/misc/openmodelica/omlibrary/update-src-libs.sh
+++ b/pkgs/applications/science/misc/openmodelica/omlibrary/update-src-libs.sh
@@ -1,5 +1,5 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -i bash -p bash
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p bash jq busybox unzip
 
 CWD=$PWD
 
@@ -12,16 +12,16 @@ chko() {
 with import <nixpkgs> {};
 fetchgit `cat $CWD/../mkderivation/src-main.nix`
 EOF
-    nix-build check.nix
-    cat result/libraries/Makefile.libs
+    nix build -f check.nix
+    jq -s "[.[]|del(.mirrors)|.[].[].[].[].zipfile]|unique|.[]" result/libraries/index.json result/libraries/install-index.json
   )
 }
 
 getsha256() {
-  URL=$(echo "$1" | sed 's/^"\(.*\)"$/\1/')
-  REV=$(echo "$2" | sed 's/^"\(.*\)"$/\1/')
-  SHA=$(nix run nixpkgs.nix-prefetch-git -c nix-prefetch-git --fetch-submodules "$URL" "$REV" 2>/dev/null | sed -n 's/.*"sha256": "\(.*\)",/\1/g p')
-  echo "{ url = $1; rev = $2; sha256 = \"$SHA\"; fetchSubmodules = true; }"
+  SHA=$(nix-prefetch-url $1 --unpack 2>/dev/null)
+  # This was the least annoying way I could come up with to recover the root folder name, since nix-prefetch-url has no stripRoot=false option
+  foldername=$(curl -L $1 2>/dev/null | busybox unzip -qql - | sed -r '1 {s/([ ]+[^ ]+){3}\s+//;q}' | sed 's:/*$::')
+  echo "{ url = \"$1\"; sha256 = \"$SHA\"; folderName = \"$foldername\"; stripRoot = true; }"
 }
 
 OUT=src-libs.nix
@@ -29,11 +29,12 @@ OUT=src-libs.nix
 echo '[' > $OUT
 
 chko |
-grep checkout-git.sh |
-tr \' \" |
-while read NM TGT URL BR REV ; do
-  echo Trying $TGT $URL $REV >&2
-  getsha256 $URL $REV >> $OUT || exit 1
+tr -d '"' |
+tail -n +2 |
+while read URL ; do
+  # read encases everything in single quotes, so this is safe
+  echo Trying $URL >&2
+  getsha256 $URL >> $OUT || exit 1
 done
 
 echo ']' >> $OUT
diff --git a/pkgs/applications/science/misc/openmodelica/omparser/Makefile.in.patch b/pkgs/applications/science/misc/openmodelica/omparser/Makefile.in.patch
deleted file mode 100644
index a8f04203a8c9..000000000000
--- a/pkgs/applications/science/misc/openmodelica/omparser/Makefile.in.patch
+++ /dev/null
@@ -1,22 +0,0 @@
---- a/Makefile.in
-+++ b/Makefile.in
-@@ -23,7 +23,7 @@
- omedit-testsuite: omedit-testsuite.skip
- omedit-testsuite.skip: omedit.skip testsuite-depends
- 	$(MAKE) -f $(defaultMakefileTarget) -C OMEdit/Testsuite
--omparser: omparser.skip
-+omparser: build-dirs omparser.skip
- omparser.skip:
- 	test -f $@ || $(MAKE) -C OMParser OMBUILDDIR=@OMBUILDDIR@ "host_short=@host_short@" CC="@CC@" CXX="@CXX@" CFLAGS="@CFLAGS@" CPPFLAGS="@CPPFLAGS@" CXXFLAGS="@CXXFLAGS@"
- omsimulator: omsimulator.skip
-@@ -134,6 +134,10 @@
- INSTALL_JAVADIR    = ${DESTDIR}${datadir}/omc/java
- INSTALL_LOCALEDIR  = ${DESTDIR}${datadir}/locale
- 
-+build-dirs:
-+	mkdir -p "@OMBUILDDIR@"/lib/@host_short@/omc
-+	mkdir -p "@OMBUILDDIR@"/include/omc
-+
- install-dirs:
- 	@test ! "${DESTDIR}/@prefix@" -ef "@OMBUILDDIR@" || (echo Error: Install and build dirs are the same && false)
- 	if [ "@APP@" = ".app" ]; then mkdir -p ${INSTALL_APPDIR}; fi
diff --git a/pkgs/applications/science/misc/openmodelica/omparser/build-dirs.txt b/pkgs/applications/science/misc/openmodelica/omparser/build-dirs.txt
new file mode 100644
index 000000000000..4de26f3c5f1f
--- /dev/null
+++ b/pkgs/applications/science/misc/openmodelica/omparser/build-dirs.txt
@@ -0,0 +1,3 @@
+build-dirs:
+	mkdir -p "@OMBUILDDIR@"/lib/@host_short@/omc
+	mkdir -p "@OMBUILDDIR@"/include/omc
diff --git a/pkgs/applications/science/misc/openmodelica/omparser/default.nix b/pkgs/applications/science/misc/openmodelica/omparser/default.nix
index 53cd2784732e..d1ba98006c39 100644
--- a/pkgs/applications/science/misc/openmodelica/omparser/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omparser/default.nix
@@ -19,7 +19,15 @@ mkOpenModelicaDerivation {
     libuuid
   ];
 
-  patches = [ ./Makefile.in.patch ];
+  postPatch = ''
+    sed -i 's|omparser.skip:|omparser.skip: build-dirs|g' Makefile.in
+    cat ${./build-dirs.txt} >> Makefile.in
+    # put the parser header files somewhere dependents can find
+    sed -i OMParser/Makefile -e '
+      s|$(OMBUILDDIR)/include/omc/|$(OMBUILDDIR)/include/omc/c/|
+      s|cp -pR|cp $(H_FILES) $(OMBUILDDIR)/include/omc/c/\n\tcp -pR|
+    '
+  '';
 
   meta = with lib; {
     description = "Antlr4-based parser of Modelica files from OpenModelica
diff --git a/pkgs/applications/science/misc/openmodelica/omplot/default.nix b/pkgs/applications/science/misc/openmodelica/omplot/default.nix
index 5656e63bf253..70a06b47fdfb 100644
--- a/pkgs/applications/science/misc/openmodelica/omplot/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omplot/default.nix
@@ -21,10 +21,18 @@ mkOpenModelicaDerivation {
     wrapQtAppsHook
   ];
 
-  postPatch = ''
+  postPatch = with openmodelica; ''
     sed -i OMPlot/Makefile.in -e 's|bindir = @includedir@|includedir = @includedir@|'
     sed -i OMPlot/OMPlot/OMPlotGUI/*.pro -e '/INCLUDEPATH +=/s|$| ../../qwt/src|'
     sed -i ''$(find -name qmake.m4) -e '/^\s*LRELEASE=/ s|LRELEASE=.*$|LRELEASE=${lib.getDev qttools}/bin/lrelease|'
+    sed -i OMPlot/OMPlot/OMPlotGUI/OMPlotGUI.config.in -e '
+      s|@OMBUILDDIR@|${omcompiler}|
+      s|@OPENMODELICAHOME@|${omcompiler}|g
+    '
+    #double quotes to interpolate $PWD
+    sed -i OMPlot/OMPlot/OMPlotGUI/OMPlotGUI.config.in -e "
+      s|-lomqwt|-L$PWD/build/lib/x86_64-linux-gnu/omc/ -lomqwt|g
+    "
   '';
 
   dontUseQmakeConfigure = true;
diff --git a/pkgs/applications/science/misc/openmodelica/omshell/default.nix b/pkgs/applications/science/misc/openmodelica/omshell/default.nix
index 972a2b664c5e..ebaee742f66c 100644
--- a/pkgs/applications/science/misc/openmodelica/omshell/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omshell/default.nix
@@ -2,7 +2,6 @@
   lib,
   qttools,
   qmake,
-  qtwebkit,
   wrapQtAppsHook,
   readline,
   openmodelica,
@@ -22,7 +21,6 @@ mkOpenModelicaDerivation {
 
   buildInputs = [
     readline
-    qtwebkit
   ];
 
   postPatch = with openmodelica; ''
@@ -36,6 +34,10 @@ mkOpenModelicaDerivation {
       s|@OMBUILDDIR@|${omcompiler}|
       s|@OPENMODELICAHOME@|${omcompiler}|
     '
+    #remove remnants of qtwebkit
+    sed -i OMShell/OMShell/OMShellGUI/OMShellGUI.pro -e '
+      s|webkitwidgets||g
+    '
     sed -i OMShell/mosh/src/Makefile.in -e '
       /^CFLAGS =/ s|-I../../../build|-I${omcompiler}|
       /^LIBS =/ s|-L@OMBUILDDIR@|-L${omcompiler}|
diff --git a/pkgs/applications/science/misc/openmodelica/omsimulator/build-dirs.txt b/pkgs/applications/science/misc/openmodelica/omsimulator/build-dirs.txt
new file mode 100644
index 000000000000..9d9275ac6a12
--- /dev/null
+++ b/pkgs/applications/science/misc/openmodelica/omsimulator/build-dirs.txt
@@ -0,0 +1,5 @@
+build-dirs:
+	mkdir -p "@OMBUILDDIR@"/lib/@host_short@/omc
+	mkdir -p "@OMBUILDDIR@"/include/omc
+	mkdir -p "@OMBUILDDIR@"/bin
+	mkdir -p "@OMBUILDDIR@"/share
diff --git a/pkgs/applications/science/misc/openmodelica/omsimulator/default.nix b/pkgs/applications/science/misc/openmodelica/omsimulator/default.nix
index 26dc2cb7f993..0ee5efa4ebf2 100644
--- a/pkgs/applications/science/misc/openmodelica/omsimulator/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omsimulator/default.nix
@@ -6,23 +6,21 @@
   libxml2,
   openmodelica,
   mkOpenModelicaDerivation,
-  fetchpatch,
+  fetchFromGitHub,
 }:
-
-mkOpenModelicaDerivation {
+let
+  bomc = fetchFromGitHub {
+    owner = "OpenModelica";
+    repo = "OMBootstrapping";
+    rev = "c289e97c41d00939a4a69fe504961b47283a6d8e";
+    sha256 = "0f6pvsw300nf1vpyzxy4qq5d0jkb7k0bi328j1pnwg5n81d57n84";
+  };
+in
+mkOpenModelicaDerivation rec {
   pname = "omsimulator";
   omdir = "OMSimulator";
   omdeps = [ openmodelica.omcompiler ];
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/OpenModelica/OMSimulator/commit/5ef06e251d639a0224adc205cdbfa1f99bf9a956.patch";
-      stripLen = 1;
-      extraPrefix = "OMSimulator/";
-      hash = "sha256-hLsS6TNEjddm2o2Optnf8n6hh14up9bWJBoztNmisH0=";
-    })
-  ];
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -35,6 +33,17 @@ mkOpenModelicaDerivation {
     "-Wno-error=implicit-function-declaration"
   ];
 
+  postPatch = ''
+    sed -i 's|omsimulator.skip:|omsimulator.skip: build-dirs|g' Makefile.in
+    cat ${./build-dirs.txt} >> Makefile.in
+    mkdir -p OMCompiler/Compiler/boot/bomc
+    cp -r ${bomc}/. OMCompiler/Compiler/boot/bomc/
+    # we don't have to go through the effort of repacking since this file is used
+    # to detect if the openmodelica bootstrap sources are already downloaded, but
+    # if detected, is not actually used.
+    touch OMCompiler/Compiler/boot/bomc/sources.tar.gz
+  '';
+
   meta = with lib; {
     description = "OpenModelica FMI & SSP-based co-simulation environment";
     homepage = "https://openmodelica.org";
