From: "qweered" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chow-multitool: init at 1.1.0
Date: Tue, 18 Feb 2025 22:26:11 +0000
Message-ID: <383187.patch.cddf315fe3ee@nixpkgs.nixlore.dev>
In-Reply-To: <383187@nixpkgs.nixlore.dev>
References: <383187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383187/commits/cddf315fe3eeed698df7a4db11bb83681884aa4c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/android-backup-extractor/package.nix   |   8 +-
 pkgs/by-name/ar/argo-workflows/package.nix    |  94 ++++++++++++++
 .../ar/argo-workflows/staticfiles.go.mod      |   3 +
 pkgs/by-name/ar/argo/package.nix              |  94 --------------
 pkgs/by-name/ar/argo/staticfiles.go.mod       |   3 -
 pkgs/by-name/ch/chow-multitool/package.nix    | 120 ++++++++++++++++++
 pkgs/by-name/ci/circup/package.nix            |   6 +-
 pkgs/by-name/cr/cryptomator/package.nix       |   4 +-
 pkgs/by-name/fn/fn-cli/package.nix            |   4 +-
 pkgs/by-name/go/gosmee/package.nix            |   4 +-
 pkgs/by-name/gu/gurk-rs/package.nix           |   6 +-
 pkgs/by-name/le/lexical/package.nix           |   6 +-
 pkgs/by-name/md/mdbook-admonish/package.nix   |   6 +-
 pkgs/by-name/mo/mokuro/package.nix            |   9 +-
 pkgs/by-name/mo/mov-cli/package.nix           |   4 +-
 pkgs/by-name/st/structorizer/package.nix      |   4 +-
 pkgs/by-name/um/umurmur/package.nix           |   4 +-
 pkgs/by-name/wi/wiremock/package.nix          |   4 +-
 pkgs/by-name/wi/witness/package.nix           |   6 +-
 pkgs/by-name/xh/xh/package.nix                |   6 +-
 pkgs/by-name/yt/ytmdesktop/package.nix        |   6 +-
 pkgs/by-name/ze/zed-editor/package.nix        |   6 +-
 .../coq-modules/coq-elpi/default.nix          |  19 ++-
 .../coq-modules/coqeal/default.nix            |  81 ++----------
 .../python-modules/shiboken2/default.nix      |   1 +
 .../python-modules/trimesh/default.nix        |  18 +--
 .../tools/misc/lighthouse-steamvr/default.nix |   6 +-
 pkgs/tools/security/cnspec/default.nix        |   6 +-
 pkgs/top-level/aliases.nix                    |   1 +
 29 files changed, 310 insertions(+), 229 deletions(-)
 create mode 100644 pkgs/by-name/ar/argo-workflows/package.nix
 create mode 100644 pkgs/by-name/ar/argo-workflows/staticfiles.go.mod
 delete mode 100644 pkgs/by-name/ar/argo/package.nix
 delete mode 100644 pkgs/by-name/ar/argo/staticfiles.go.mod
 create mode 100644 pkgs/by-name/ch/chow-multitool/package.nix

diff --git a/pkgs/by-name/an/android-backup-extractor/package.nix b/pkgs/by-name/an/android-backup-extractor/package.nix
index 61d8f55ea538..99cb71e60bd0 100644
--- a/pkgs/by-name/an/android-backup-extractor/package.nix
+++ b/pkgs/by-name/an/android-backup-extractor/package.nix
@@ -6,13 +6,13 @@
   jre,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "android-backup-extractor";
-  version = "20210909062443-4c55371";
+  version = "0-unstable-2025-01-15-62310d4";
 
   src = fetchurl {
-    url = "https://github.com/nelenkov/android-backup-extractor/releases/download/${version}/abe.jar";
-    sha256 = "0ms241kb4h9y9apr637sb4kw5mml40c1ac0q4jcxhnwr3dr05w1q";
+    url = "https://github.com/nelenkov/android-backup-extractor/releases/download/latest/abe-62310d4.jar";
+    hash = "sha256-KY85I8OJCH7z6U6y9UbelFb3rvBVCid+AjJcucNGLdA=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
new file mode 100644
index 000000000000..c74969733c71
--- /dev/null
+++ b/pkgs/by-name/ar/argo-workflows/package.nix
@@ -0,0 +1,94 @@
+{ lib
+, stdenv
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, pkgsBuildBuild
+}:
+
+let
+  # Argo can package a static server in the CLI using the `staticfiles` go module.
+  # We build the CLI without the static server for simplicity, but the tool is still required for
+  # compilation to succeed.
+  # See: https://github.com/argoproj/argo/blob/d7690e32faf2ac5842468831daf1443283703c25/Makefile#L117
+  staticfiles = pkgsBuildBuild.buildGoModule rec {
+    name = "staticfiles";
+
+    src = fetchFromGitHub {
+      owner = "bouk";
+      repo = "staticfiles";
+      rev = "827d7f6389cd410d0aa3f3d472a4838557bf53dd";
+      hash = "sha256-wchj5KjhTmhc4XVW0sRFCcyx5W9am8TNAIhej3WFWXU=";
+    };
+
+    vendorHash = null;
+
+    excludedPackages = [ "./example" ];
+
+    preBuild = ''
+      cp ${./staticfiles.go.mod} go.mod
+    '';
+
+    ldflags = [ "-s" "-w" ];
+  };
+in
+buildGoModule rec {
+  pname = "argo-workflows";
+  version = "3.6.3";
+
+  src = fetchFromGitHub {
+    owner = "argoproj";
+    repo = "argo";
+    tag = "v${version}";
+    hash = "sha256-FbhF/oPWtcDqukeQf+NjfSCieQmrSTKBn3vbRr9IQIE=";
+  };
+
+  vendorHash = "sha256-uCIdZkoPgppJtrFf7nOVIyEXo1bVILYXNs5LtLLLmsY=";
+
+  doCheck = false;
+
+  subPackages = [
+    "cmd/argo"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  preBuild = ''
+    mkdir -p ui/dist/app
+    echo "Built without static files" > ui/dist/app/index.html
+
+    ${staticfiles}/bin/staticfiles -o server/static/files.go ui/dist/app
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/argoproj/argo-workflows/v3.buildDate=unknown"
+    "-X github.com/argoproj/argo-workflows/v3.gitCommit=${src.rev}"
+    "-X github.com/argoproj/argo-workflows/v3.gitTag=${src.rev}"
+    "-X github.com/argoproj/argo-workflows/v3.gitTreeState=clean"
+    "-X github.com/argoproj/argo-workflows/v3.version=${version}"
+  ];
+
+  postInstall = ''
+    for shell in bash zsh; do
+      ${if (stdenv.buildPlatform == stdenv.hostPlatform)
+        then "$out/bin/argo"
+        else "${pkgsBuildBuild.argo}/bin/argo"
+      } completion $shell > argo.$shell
+      installShellCompletion argo.$shell
+    done
+  '';
+
+  meta = with lib; {
+    description = "Container native workflow engine for Kubernetes";
+    mainProgram = "argo";
+    homepage = "https://github.com/argoproj/argo";
+    changelog = "https://github.com/argoproj/argo-workflows/blob/v${version}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ groodt ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/ar/argo-workflows/staticfiles.go.mod b/pkgs/by-name/ar/argo-workflows/staticfiles.go.mod
new file mode 100644
index 000000000000..952de850dc72
--- /dev/null
+++ b/pkgs/by-name/ar/argo-workflows/staticfiles.go.mod
@@ -0,0 +1,3 @@
+module bou.ke/staticfiles
+
+go 1.18
diff --git a/pkgs/by-name/ar/argo/package.nix b/pkgs/by-name/ar/argo/package.nix
deleted file mode 100644
index f4a8825b9554..000000000000
--- a/pkgs/by-name/ar/argo/package.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{ lib
-, stdenv
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, pkgsBuildBuild
-}:
-
-let
-  # Argo can package a static server in the CLI using the `staticfiles` go module.
-  # We build the CLI without the static server for simplicity, but the tool is still required for
-  # compilation to succeed.
-  # See: https://github.com/argoproj/argo/blob/d7690e32faf2ac5842468831daf1443283703c25/Makefile#L117
-  staticfiles = pkgsBuildBuild.buildGoModule rec {
-    name = "staticfiles";
-
-    src = fetchFromGitHub {
-      owner = "bouk";
-      repo = "staticfiles";
-      rev = "827d7f6389cd410d0aa3f3d472a4838557bf53dd";
-      hash = "sha256-wchj5KjhTmhc4XVW0sRFCcyx5W9am8TNAIhej3WFWXU=";
-    };
-
-    vendorHash = null;
-
-    excludedPackages = [ "./example" ];
-
-    preBuild = ''
-      cp ${./staticfiles.go.mod} go.mod
-    '';
-
-    ldflags = [ "-s" "-w" ];
-  };
-in
-buildGoModule rec {
-  pname = "argo";
-  version = "3.6.3";
-
-  src = fetchFromGitHub {
-    owner = "argoproj";
-    repo = "argo";
-    tag = "v${version}";
-    hash = "sha256-FbhF/oPWtcDqukeQf+NjfSCieQmrSTKBn3vbRr9IQIE=";
-  };
-
-  vendorHash = "sha256-uCIdZkoPgppJtrFf7nOVIyEXo1bVILYXNs5LtLLLmsY=";
-
-  doCheck = false;
-
-  subPackages = [
-    "cmd/argo"
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  preBuild = ''
-    mkdir -p ui/dist/app
-    echo "Built without static files" > ui/dist/app/index.html
-
-    ${staticfiles}/bin/staticfiles -o server/static/files.go ui/dist/app
-  '';
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/argoproj/argo-workflows/v3.buildDate=unknown"
-    "-X github.com/argoproj/argo-workflows/v3.gitCommit=${src.rev}"
-    "-X github.com/argoproj/argo-workflows/v3.gitTag=${src.rev}"
-    "-X github.com/argoproj/argo-workflows/v3.gitTreeState=clean"
-    "-X github.com/argoproj/argo-workflows/v3.version=${version}"
-  ];
-
-  postInstall = ''
-    for shell in bash zsh; do
-      ${if (stdenv.buildPlatform == stdenv.hostPlatform)
-        then "$out/bin/argo"
-        else "${pkgsBuildBuild.argo}/bin/argo"
-      } completion $shell > argo.$shell
-      installShellCompletion argo.$shell
-    done
-  '';
-
-  meta = with lib; {
-    description = "Container native workflow engine for Kubernetes";
-    mainProgram = "argo";
-    homepage = "https://github.com/argoproj/argo";
-    changelog = "https://github.com/argoproj/argo-workflows/blob/v${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ groodt ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/ar/argo/staticfiles.go.mod b/pkgs/by-name/ar/argo/staticfiles.go.mod
deleted file mode 100644
index 952de850dc72..000000000000
--- a/pkgs/by-name/ar/argo/staticfiles.go.mod
+++ /dev/null
@@ -1,3 +0,0 @@
-module bou.ke/staticfiles
-
-go 1.18
diff --git a/pkgs/by-name/ch/chow-multitool/package.nix b/pkgs/by-name/ch/chow-multitool/package.nix
new file mode 100644
index 000000000000..f77f4f7fe701
--- /dev/null
+++ b/pkgs/by-name/ch/chow-multitool/package.nix
@@ -0,0 +1,120 @@
+{
+  alsa-lib,
+  cmake,
+  curl,
+  libepoxy,
+  fetchFromGitHub,
+  freetype,
+  gtk3,
+  lib,
+  libXcursor,
+  libXdmcp,
+  libXext,
+  libXinerama,
+  libXrandr,
+  libXtst,
+  libdatrie,
+  libjack2,
+  libpsl,
+  libselinux,
+  libsepol,
+  libsysprof-capture,
+  libthai,
+  libuuid,
+  libxkbcommon,
+  nix-update-script,
+  pcre,
+  pcre2,
+  pkg-config,
+  sqlite,
+  webkitgtk_4_0,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chow-multitool";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Chowdhury-DSP";
+    repo = "ChowMultiTool";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vyVa+l/Ie+CwnLjDyEEd0Aq8JCZfaoXaowR2QSgQ4LQ=";
+    fetchSubmodules = true;
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+  ];
+
+  buildInputs = [
+    alsa-lib
+    curl
+    libepoxy
+    freetype
+    gtk3
+    libXcursor
+    libXdmcp
+    libXext
+    libXinerama
+    libXrandr
+    libXtst
+    libdatrie
+    libjack2
+    libpsl
+    libselinux
+    libsepol
+    libsysprof-capture
+    libthai
+    libuuid
+    libxkbcommon
+    pcre
+    pcre2
+    sqlite
+    webkitgtk_4_0
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_AR=${stdenv.cc.cc}/bin/gcc-ar"
+    "-DCMAKE_RANLIB=${stdenv.cc.cc}/bin/gcc-ranlib"
+    "-DCMAKE_NM=${stdenv.cc.cc}/bin/gcc-nm"
+  ];
+
+  cmakeBuildType = "Release";
+
+  # LTO does not work for this plugin, disable it
+  postPatch = ''
+    sed -i -e '/juce::juce_recommended_lto_flags/d' modules/CMakeLists.txt
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib/lv2 $out/lib/vst3 $out/bin $out/lib/clap
+    cd ChowMultiTool_artefacts/${finalAttrs.cmakeBuildType}
+    cp -r LV2/ChowMultiTool.lv2 $out/lib/lv2
+    cp -r VST3/ChowMultiTool.vst3 $out/lib/vst3
+    cp -r CLAP/ChowMultiTool.clap $out/lib/clap
+    cp Standalone/ChowMultiTool  $out/bin
+  '';
+
+  # JUCE dlopens these, make sure they are in rpath
+  # Otherwise, segfault will happen
+  NIX_LDFLAGS = (
+    toString [
+      "-lX11"
+      "-lXext"
+      "-lXcursor"
+      "-lXinerama"
+      "-lXrandr"
+    ]
+  );
+
+  meta = {
+    homepage = "https://github.com/Chowdhury-DSP/ChowMultiTool";
+    description = "Multi-Tool Audio Plugin";
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ci/circup/package.nix b/pkgs/by-name/ci/circup/package.nix
index c7464f2ee953..2f4ac456ecbb 100644
--- a/pkgs/by-name/ci/circup/package.nix
+++ b/pkgs/by-name/ci/circup/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "circup";
-  version = "2.1.1";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adafruit";
     repo = "circup";
     tag = version;
-    hash = "sha256-G2c2Psd5cyjKkpqYQOLVWSeLIWdoxYm45KLT0q7cTzQ=";
+    hash = "sha256-lmuxqkZVByJwnfHj4yljWQwTvdLnguq3hZm6a7LN6Xo=";
   };
 
   pythonRelaxDeps = [ "semver" ];
@@ -47,7 +47,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "CircuitPython library updater";
     homepage = "https://github.com/adafruit/circup";
-    changelog = "https://github.com/adafruit/circup/releases/tag/${version}";
+    changelog = "https://github.com/adafruit/circup/releases/tag/${src.tag}";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
     mainProgram = "circup";
diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index 1badd7aee2ff..bee6f77e3291 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -17,13 +17,13 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "cryptomator";
-  version = "1.15.0";
+  version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "cryptomator";
     repo = "cryptomator";
     tag = version;
-    hash = "sha256-fGn8jsPHwGHSiXgIfkMtSYut6pVg8p9+N/uDUlj2Wwc=";
+    hash = "sha256-yNCVSaA2GtTFUYoN7IZxEYMxkkQwMiNnfnmSXaruFjM=";
   };
 
   mvnJdk = jdk;
diff --git a/pkgs/by-name/fn/fn-cli/package.nix b/pkgs/by-name/fn/fn-cli/package.nix
index 01be247931a6..60a6d684efca 100644
--- a/pkgs/by-name/fn/fn-cli/package.nix
+++ b/pkgs/by-name/fn/fn-cli/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "fn";
-  version = "0.6.36";
+  version = "0.6.38";
 
   src = fetchFromGitHub {
     owner = "fnproject";
     repo = "cli";
     rev = version;
-    hash = "sha256-JL1Xobmt6T7sSbEEj8L5+XB8/LbxMjhcmRxO//xVSQQ=";
+    hash = "sha256-JzOt0wjlChK07NhZ0y5kFtsmN5cLL4dJStogmGucAgc=";
   };
 
   vendorHash = null;
diff --git a/pkgs/by-name/go/gosmee/package.nix b/pkgs/by-name/go/gosmee/package.nix
index f1cc58016c5c..47cd46c5f620 100644
--- a/pkgs/by-name/go/gosmee/package.nix
+++ b/pkgs/by-name/go/gosmee/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "gosmee";
-  version = "0.22.3";
+  version = "0.22.4";
 
   src = fetchFromGitHub {
     owner = "chmouel";
     repo = "gosmee";
     rev = "v${version}";
-    hash = "sha256-zfPD01ARc5nye3Iq01sziC72nnuY3LhZshNugBtdnXs=";
+    hash = "sha256-e+Mkhkk+PTeTipWFnjiJ8jLMYB7D+/FCWaOuaKe1jr4=";
   };
   vendorHash = null;
 
diff --git a/pkgs/by-name/gu/gurk-rs/package.nix b/pkgs/by-name/gu/gurk-rs/package.nix
index 172490f3a449..a26e7fc32de1 100644
--- a/pkgs/by-name/gu/gurk-rs/package.nix
+++ b/pkgs/by-name/gu/gurk-rs/package.nix
@@ -18,13 +18,13 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "gurk-rs";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "boxdot";
     repo = "gurk-rs";
     tag = "v${version}";
-    hash = "sha256-cNKUQlCzhOgyWoitHjRoVdehj8AUEslHBCGxH9nRWF4=";
+    hash = "sha256-FSnKBSRhnHwjMzC8zGU/AHBuPX44EjMLS+3wHkf6IZw=";
   };
 
   postPatch = ''
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
 
   useFetchCargoVendor = true;
 
-  cargoHash = "sha256-eh7ZD8ZX1oKiJbJcVtk6pczb6HxNM6md93P/22Qn5u0=";
+  cargoHash = "sha256-6+AFyQjbtxKHbMhYhfu9pUoz/cWGtl5o+IA6kFO4Zjk=";
 
   nativeBuildInputs = [
     protobuf
diff --git a/pkgs/by-name/le/lexical/package.nix b/pkgs/by-name/le/lexical/package.nix
index e89199f6e416..dbdbfa298ae0 100644
--- a/pkgs/by-name/le/lexical/package.nix
+++ b/pkgs/by-name/le/lexical/package.nix
@@ -9,19 +9,19 @@
 
 beamPackages.mixRelease rec {
   pname = "lexical";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "lexical-lsp";
     repo = "lexical";
     tag = "v${version}";
-    hash = "sha256-mgchXc46sMN1UcgyO8uWusl2bEJr/5PqfwJ2c6j6SoI=";
+    hash = "sha256-p8XSJBX1igwC+ssEJGD8wb/ZYaEgLGozlY8N6spo3cA=";
   };
 
   mixFodDeps = beamPackages.fetchMixDeps {
     inherit pname version src;
 
-    hash = "sha256-Ee8RbLkb7jkdK91G4TAUIlPthBP5OyeynHJGg87UvBI=";
+    hash = "sha256-g6BZGJ33oBDXmjbb/kBfPhart4En/iDlt4yQJYeuBzw=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/md/mdbook-admonish/package.nix b/pkgs/by-name/md/mdbook-admonish/package.nix
index 1e41e3056248..7533d25f6c7c 100644
--- a/pkgs/by-name/md/mdbook-admonish/package.nix
+++ b/pkgs/by-name/md/mdbook-admonish/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mdbook-admonish";
-  version = "1.18.0";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "tommilligan";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-GNQIOjgHCt3XPCzF0RjV9YStI8psLdHhTPuTkdgx8vA=";
+    hash = "sha256-rlJowyyB83bNqzOavggbwVJg9/GYZLYjGr8Pv/O6UBE=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-GbXLlWHbLL7HbyuX223S/o1/+LwbK8FjL7lnEgVVn00=";
+  cargoHash = "sha256-ilX/Tky3eQB0Aumz+gRRyaVz/MAM/qiNrGulZSPGUg0=";
 
   meta = {
     description = "Preprocessor for mdbook to add Material Design admonishments";
diff --git a/pkgs/by-name/mo/mokuro/package.nix b/pkgs/by-name/mo/mokuro/package.nix
index d1b14f45c289..139f1ad7e06f 100644
--- a/pkgs/by-name/mo/mokuro/package.nix
+++ b/pkgs/by-name/mo/mokuro/package.nix
@@ -6,19 +6,17 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mokuro";
-  version = "0.2.1";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kha-white";
     repo = "mokuro";
-    rev = "v${version}";
-    hash = "sha256-+hcc3spbpktavqJ8q4kuQFpkm0PYIru6UdpkU7L8XI4=";
+    tag = "v${version}";
+    hash = "sha256-cdbkculYPPWCSqBufpgt4EU3ne6KU2Dxk0xsvkdMZHA=";
     fetchSubmodules = true;
   };
 
-  pythonRelaxDeps = [ "torchvision" ];
-
   build-system = with python3Packages; [ setuptools-scm ];
 
   dependencies = with python3Packages; [
@@ -45,6 +43,7 @@ python3Packages.buildPythonApplication rec {
   doCheck = false;
 
   meta = {
+    changelog = "https://github.com/kha-white/mokuro/releases/tag/v${version}";
     description = "Read Japanese manga inside browser with selectable text";
     homepage = "https://github.com/kha-white/mokuro";
     license = lib.licenses.gpl3Only;
diff --git a/pkgs/by-name/mo/mov-cli/package.nix b/pkgs/by-name/mo/mov-cli/package.nix
index 0e0c0004ebe3..c1980c975fa5 100644
--- a/pkgs/by-name/mo/mov-cli/package.nix
+++ b/pkgs/by-name/mo/mov-cli/package.nix
@@ -9,7 +9,7 @@
 
 let
   pname = "mov-cli";
-  version = "4.4.16";
+  version = "4.4.18";
 in
 python3.pkgs.buildPythonPackage {
   inherit pname version;
@@ -19,7 +19,7 @@ python3.pkgs.buildPythonPackage {
     owner = "mov-cli";
     repo = "mov-cli";
     tag = version;
-    hash = "sha256-hOnbBXzg9S0pqEcdXVrdG+P9tLqE8NC++ppOwqd+y+M=";
+    hash = "sha256-4NgDhxBL2llla0248hAflVbqFaRUmITCafLHQWagLOM=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
diff --git a/pkgs/by-name/st/structorizer/package.nix b/pkgs/by-name/st/structorizer/package.nix
index a112a0bb0112..9b8db6ac84a7 100644
--- a/pkgs/by-name/st/structorizer/package.nix
+++ b/pkgs/by-name/st/structorizer/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "structorizer";
-  version = "3.32-25";
+  version = "3.32-26";
 
   desktopItems = [
     (makeDesktopItem {
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     owner = "fesch";
     repo = "Structorizer.Desktop";
     rev = version;
-    hash = "sha256-JZHS3QtPNVajrNkEoAT606Yn2OZ8KuFeMZCxNyZxAy8=";
+    hash = "sha256-hRcs0fey+6YCXcWXNTWuAnaRfmRNL2Cpn+dry8wYRSg=";
   };
 
   patches = [
diff --git a/pkgs/by-name/um/umurmur/package.nix b/pkgs/by-name/um/umurmur/package.nix
index d2e5aa049896..60f42bf77bdc 100644
--- a/pkgs/by-name/um/umurmur/package.nix
+++ b/pkgs/by-name/um/umurmur/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "umurmur";
-  version = "0.2.20";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "umurmur";
     repo = "umurmur";
     rev = version;
-    sha256 = "sha256-jp5+NbGmT90ksffvpLYIX2q5cPeVidDCYMPvLHCiP68=";
+    sha256 = "sha256-q5k1Lv+/Kz602QFcdb/FoWWaH9peAQIf7u1NTCWKTBM=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/by-name/wi/wiremock/package.nix b/pkgs/by-name/wi/wiremock/package.nix
index f12271f0d84d..29d2dfd26ad5 100644
--- a/pkgs/by-name/wi/wiremock/package.nix
+++ b/pkgs/by-name/wi/wiremock/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wiremock";
-  version = "3.11.0";
+  version = "3.12.0";
 
   src = fetchurl {
     url = "mirror://maven/org/wiremock/wiremock-standalone/${finalAttrs.version}/wiremock-standalone-${finalAttrs.version}.jar";
-    hash = "sha256-hfR+7NVN32qidcmjzq+OIAytMNJrUppwbdVeO/OkeH4=";
+    hash = "sha256-xBylDIazUsvIVGitrdF/cdHiTm3N4yh032sPESmfe0E=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/wi/witness/package.nix b/pkgs/by-name/wi/witness/package.nix
index d52ea85af158..fbeb249cd0c2 100644
--- a/pkgs/by-name/wi/witness/package.nix
+++ b/pkgs/by-name/wi/witness/package.nix
@@ -11,15 +11,15 @@
 
 buildGoModule rec {
   pname = "witness";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "in-toto";
     repo = "witness";
     rev = "v${version}";
-    sha256 = "sha256-eHAEaecL4bJUZfFiXK3NqgTZU9l6b46WI/vDBuAqCUw=";
+    sha256 = "sha256-KqsBeKtMLLCtGoFfYOgIy0b+fYRpV7zCHVjPzgXj6Zo=";
   };
-  vendorHash = "sha256-AZRY8N88dUKAybdstSTRB8sirx4L4ZmiffQ7Qwlpb/8=";
+  vendorHash = "sha256-0zl+sdF6ZNAW2R9MskLvwfd1ppMtvFgkUvp5ibh23oI=";
 
   nativeBuildInputs = [ installShellFiles ];
 
diff --git a/pkgs/by-name/xh/xh/package.nix b/pkgs/by-name/xh/xh/package.nix
index 2afe5d5ef48e..a91cba99b26e 100644
--- a/pkgs/by-name/xh/xh/package.nix
+++ b/pkgs/by-name/xh/xh/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "xh";
-  version = "0.23.1";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "ducaale";
     repo = "xh";
     rev = "v${version}";
-    hash = "sha256-fNsiM9B3E34x8m+RuVlZXIhsoB0JaxloAUfa0RmXobQ=";
+    hash = "sha256-5Eq/rJ917zjlTnuxdIWhBNr8LA/ag+fyECYYX5k2S7I=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-uF2FoDgQQjLAiI2bjtLKmGxRINdF6RHSXR8j0TWDXkU=";
+  cargoHash = "sha256-jeEhlpOl4ZiR1kQxCI3e6jacszVogzROpFC2w43BjZ0=";
 
   buildFeatures = lib.optional withNativeTls "native-tls";
 
diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
index b1df83104aa2..d5e537c4d43d 100644
--- a/pkgs/by-name/yt/ytmdesktop/package.nix
+++ b/pkgs/by-name/yt/ytmdesktop/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ytmdesktop";
-  version = "2.0.6";
+  version = "2.0.7";
 
   desktopItems = [
     (makeDesktopItem {
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/ytmdesktop/ytmdesktop/releases/download/v${finalAttrs.version}/youtube-music-desktop-app_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-uLTnVA9ooGlbtmUGoYtrT9IlOhTAJpEXMr1GSs3ae/8=";
+    hash = "sha256-bdP6vIAUoFYLvEvxtG69tBuL94EQQVwNyeuQibRMMbk=";
   };
 
   unpackPhase = ''
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     asar extract resources/app.asar patched-asar
 
     # workaround for https://github.com/electron/electron/issues/31121
-    substituteInPlace patched-asar/.webpack/main/index.js \
+    substituteInPlace patched-asar/.vite/main/index.js \
       --replace-fail "process.resourcesPath" "'$out/lib/resources'"
 
     asar pack patched-asar resources/app.asar
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 8b64da7f2ac4..818afbe97867 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -96,7 +96,7 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "zed-editor";
-  version = "0.173.10";
+  version = "0.173.11";
 
   outputs = [ "out" ] ++ lib.optional buildRemoteServer "remote_server";
 
@@ -104,7 +104,7 @@ rustPlatform.buildRustPackage rec {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${version}";
-    hash = "sha256-6GVRJUBCXD9ohRcOATK/tzh7e7icyZzA/SuCAL9DauQ=";
+    hash = "sha256-iHojGnVW8cNRVwHghDAymPrznFYWaC4n/WfjRYGsHtw=";
   };
 
   patches = [
@@ -124,7 +124,7 @@ rustPlatform.buildRustPackage rec {
   '';
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-xtziusGBsSni/ZtG+OzIkWxp3azg54G4r/5Wi9n9cyc=";
+  cargoHash = "sha256-Gen/WJUoYgGYDYS1hW563dQc8zDMMQnvF0Mk49TNWJo=";
 
   nativeBuildInputs =
     [
diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index 9fe57b01822c..815e792d4b38 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -132,9 +132,9 @@ patched-derivation3 = patched-derivation2.overrideAttrs
 patched-derivation4 = patched-derivation3.overrideAttrs
   (
     o:
-    # this is just a wrapper for rocPackages.bignums for Rocq >= 9.0
-    lib.optionalAttrs (coq.version != null && (coq.version == "dev"
-                       || lib.versions.isGe "9.0" coq.version)) {
+    # this is just a wrapper for rocPackages.rocq-elpi for Rocq >= 9.0
+    if coq.version != null && (coq.version == "dev"
+                               || lib.versions.isGe "9.0" coq.version) then {
       configurePhase = ''
         echo no configuration
       '';
@@ -146,6 +146,19 @@ patched-derivation4 = patched-derivation3.overrideAttrs
       '';
       propagatedBuildInputs = o.propagatedBuildInputs
         ++ [ rocqPackages.rocq-elpi ];
+    } else lib.optionalAttrs (o.version != null && (o.version == "dev"
+                              || lib.versions.isGe "2.5.0" o.version)) {
+      configurePhase = ''
+        make dune-files || true
+      '';
+      buildPhase = ''
+        dune build -p rocq-elpi @install ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+      '';
+      installPhase = ''
+        dune install --root . rocq-elpi --prefix=$out --libdir $OCAMLFIND_DESTDIR
+        mkdir $out/lib/coq/
+        mv $OCAMLFIND_DESTDIR/coq $out/lib/coq/${coq.coq-version}
+      '';
     }
   );
 in patched-derivation4
diff --git a/pkgs/development/coq-modules/coqeal/default.nix b/pkgs/development/coq-modules/coqeal/default.nix
index d748b956c42b..bc658fcfa7ed 100644
--- a/pkgs/development/coq-modules/coqeal/default.nix
+++ b/pkgs/development/coq-modules/coqeal/default.nix
@@ -18,75 +18,20 @@ derivation = mkCoqDerivation {
   inherit version;
   defaultVersion =
     with lib.versions;
-    lib.switch
-      [ coq.version mathcomp.version ]
-      [
-        {
-          cases = [
-            (range "8.16" "8.20")
-            (isGe "2.1.0")
-          ];
-          out = "2.0.3";
-        }
-        {
-          cases = [
-            (range "8.16" "8.20")
-            (isGe "2.0.0")
-          ];
-          out = "2.0.1";
-        }
-        {
-          cases = [
-            (range "8.16" "8.17")
-            (isGe "2.0.0")
-          ];
-          out = "2.0.0";
-        }
-        {
-          cases = [
-            (range "8.15" "8.18")
-            (range "1.15.0" "1.18.0")
-          ];
-          out = "1.1.3";
-        }
-        {
-          cases = [
-            (range "8.13" "8.17")
-            (range "1.13.0" "1.18.0")
-          ];
-          out = "1.1.1";
-        }
-        {
-          cases = [
-            (range "8.10" "8.15")
-            (range "1.12.0" "1.18.0")
-          ];
-          out = "1.1.0";
-        }
-        {
-          cases = [
-            (isGe "8.10")
-            (range "1.11.0" "1.12.0")
-          ];
-          out = "1.0.5";
-        }
-        {
-          cases = [
-            (isGe "8.7")
-            "1.11.0"
-          ];
-          out = "1.0.4";
-        }
-        {
-          cases = [
-            (isGe "8.7")
-            "1.10.0"
-          ];
-          out = "1.0.3";
-        }
-      ]
-      null;
+    lib.switch [ coq.version mathcomp.version ] [
+      { cases = [ (range "9.0" "9.0") (isGe "2.3.0") ]; out = "2.1.0"; }
+      { cases = [ (range "8.16" "8.20") (isGe "2.1.0") ]; out = "2.0.3"; }
+      { cases = [ (range "8.16" "8.20") (isGe "2.0.0") ]; out = "2.0.1"; }
+      { cases = [ (range "8.16" "8.17") (isGe "2.0.0") ]; out = "2.0.0"; }
+      { cases = [ (range "8.15" "8.18") (range "1.15.0" "1.18.0") ]; out = "1.1.3"; }
+      { cases = [ (range "8.13" "8.17") (range "1.13.0" "1.18.0") ]; out = "1.1.1"; }
+      { cases = [ (range "8.10" "8.15") (range "1.12.0" "1.18.0") ]; out = "1.1.0"; }
+      { cases = [ (isGe "8.10") (range "1.11.0" "1.12.0") ]; out = "1.0.5"; }
+      { cases = [ (isGe "8.7") "1.11.0" ]; out = "1.0.4"; }
+      { cases = [ (isGe "8.7") "1.10.0" ]; out = "1.0.3"; }
+    ] null;
 
+  release."2.1.0".sha256 = "sha256-UoDxy2BKraDyRsO42GXRo26O74OF51biZQGkIMWLf8Y=";
   release."2.0.3".sha256 = "sha256-5lDq7IWlEW0EkNzYPu+dA6KOvRgy53W/alikpDr/Kd0=";
   release."2.0.1".sha256 = "sha256-d/IQ4IdS2tpyPewcGobj2S6m2HU+iXQmlvR+ITNIcjI=";
   release."2.0.0".sha256 = "sha256-SG/KVnRJz2P+ZxkWVp1dDOnc/JVgigoexKfRUh1Y0GM";
diff --git a/pkgs/development/python-modules/shiboken2/default.nix b/pkgs/development/python-modules/shiboken2/default.nix
index 88f59fc86ebb..14ab87dd56b8 100644
--- a/pkgs/development/python-modules/shiboken2/default.nix
+++ b/pkgs/development/python-modules/shiboken2/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation {
         setuptools
       ]
     ))
+    qt5.qmake
   ];
 
   buildInputs =
diff --git a/pkgs/development/python-modules/trimesh/default.nix b/pkgs/development/python-modules/trimesh/default.nix
index a1ff069ce3fe..7d8db0b0ad66 100644
--- a/pkgs/development/python-modules/trimesh/default.nix
+++ b/pkgs/development/python-modules/trimesh/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   pytestCheckHook,
   pythonOlder,
@@ -11,14 +11,16 @@
 
 buildPythonPackage rec {
   pname = "trimesh";
-  version = "4.6.1";
+  version = "4.6.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-/uoiGFhKZnEzinDryUMwpoxZwSggV0ZPd9kqgB1vQPI=";
+  src = fetchFromGitHub {
+    owner = "mikedh";
+    repo = "trimesh";
+    tag = version;
+    hash = "sha256-ttOawg1mdGkV1Pi0CmFR4VtmZ9MUxPed0KoXLwlbUPE=";
   };
 
   build-system = [ setuptools ];
@@ -39,13 +41,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "trimesh" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python library for loading and using triangular meshes";
     homepage = "https://trimesh.org/";
     changelog = "https://github.com/mikedh/trimesh/releases/tag/${version}";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "trimesh";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       gebner
       pbsds
     ];
diff --git a/pkgs/tools/misc/lighthouse-steamvr/default.nix b/pkgs/tools/misc/lighthouse-steamvr/default.nix
index 77afc0114258..fbb8e2647c67 100644
--- a/pkgs/tools/misc/lighthouse-steamvr/default.nix
+++ b/pkgs/tools/misc/lighthouse-steamvr/default.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "Lighthouse";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "ShayBox";
     repo = pname;
     rev = version;
-    hash = "sha256-uJ8U4knNKAliHjxP0JnV1lSCEsB6OHyYSbb5aWboYV4=";
+    hash = "sha256-3zcMxPOJ4Vvl3HTK13pG3/4duK+2O6i4acv9Uz5zWjA=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-YJgtkrDs7cBpjux0SE6TTXcduZRC+8+4SMMiCXYeCYI=";
+  cargoHash = "sha256-iVcNwWADF84yQyzIb8WJpJqWGVAaHOVnbdDHFeHXHyI=";
 
   nativeBuildInputs = [ pkg-config ];
 
diff --git a/pkgs/tools/security/cnspec/default.nix b/pkgs/tools/security/cnspec/default.nix
index ccedb83598c2..abebb20ecdff 100644
--- a/pkgs/tools/security/cnspec/default.nix
+++ b/pkgs/tools/security/cnspec/default.nix
@@ -6,18 +6,18 @@
 
 buildGoModule rec {
   pname = "cnspec";
-  version = "11.41.0";
+  version = "11.42.0";
 
   src = fetchFromGitHub {
     owner = "mondoohq";
     repo = "cnspec";
     tag = "v${version}";
-    hash = "sha256-MAJFTlzBa9thdyVKS1zH9PKpIy2HXYESZR5zfOURIgI=";
+    hash = "sha256-Occ64wXqYzUw6RZ4fVb85ZotaLRw6R9EcF36BMLJ4ww=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-k9/SfOZvq7o0SzY7UP8MD2LUG7//z8p6ZJL6UXUZrIA=";
+  vendorHash = "sha256-rdNFH2DbZqilA9Qk+8MJeMBziRDoNQRQ7qbhdc1FUbU=";
 
   subPackages = [ "apps/cnspec" ];
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1f24eadb8713..70b2a5d18cea 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -121,6 +121,7 @@ mapAliases {
   apple-sdk_10_15 = throw "apple-sdk_10_15 was removed as Nixpkgs no longer supports macOS 10.15; see the 25.05 release notes"; # Added 2024-10-27
   appthreat-depscan = dep-scan; # Added 2024-04-10
   arcanist = throw "arcanist was removed as phabricator is not supported and does not accept fixes"; # Added 2024-06-07
+  argo = argo-workflows; # Added 2025-02-01
   aria = aria2; # Added 2024-03-26
   armcord = throw "ArmCord was renamed to legcord by the upstream developers. Action is required to migrate configurations between the two applications. Please see this PR for more details: https://github.com/NixOS/nixpkgs/pull/347971"; # Added 2024-10-11
   aseprite-unfree = aseprite; # Added 2023-08-26
