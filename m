From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imgbrd-grabber: 7.10.0 -> 7.12.2
Date: Fri, 17 May 2024 14:02:30 +0000
Message-ID: <312447.patch.31c78cbfe6e2@nixpkgs.nixlore.dev>
In-Reply-To: <312447@nixpkgs.nixlore.dev>
References: <312447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312447/commits/31c78cbfe6e22864ce1edf47b398ce5b92989c6a
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/imgbrd-grabber/default.nix       | 100 ------------------
 pkgs/by-name/im/imgbrd-grabber/package.nix    | 100 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 100 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/applications/graphics/imgbrd-grabber/default.nix
 create mode 100644 pkgs/by-name/im/imgbrd-grabber/package.nix

diff --git a/pkgs/applications/graphics/imgbrd-grabber/default.nix b/pkgs/applications/graphics/imgbrd-grabber/default.nix
deleted file mode 100644
index 72d9d9cc1e01..000000000000
--- a/pkgs/applications/graphics/imgbrd-grabber/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{ lib
-, stdenv
-, cmake
-, fetchFromGitHub
-, wrapQtAppsHook
-, qtmultimedia
-, qttools
-, qtdeclarative
-, qtnetworkauth
-, qtbase
-, makeWrapper
-, catch2
-, nodejs
-, libpulseaudio
-, openssl
-, rsync
-, typescript
-}:
-
-stdenv.mkDerivation rec {
-  pname = "imgbrd-grabber";
-  version = "7.10.0";
-
-  src = fetchFromGitHub {
-    owner = "Bionus";
-    repo = "imgbrd-grabber";
-    rev = "v${version}";
-    sha256 = "sha256-AT6pN2do0LlH6xAXKcFQv+oderD88/EiG1JnCw6kOOg=";
-    fetchSubmodules = true;
-  };
-
-  buildInputs = [
-    openssl
-    libpulseaudio
-    typescript
-  ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    qtmultimedia
-    qtbase
-    qtdeclarative
-    qttools
-    qtnetworkauth
-    nodejs
-    cmake
-    wrapQtAppsHook
-  ];
-
-  extraOutputsToLink = [ "doc" ];
-
-  postPatch = ''
-    # the package.sh script provides some install helpers
-    # using this might make it easier to maintain/less likely for the
-    # install phase to fail across version bumps
-    patchShebangs ./scripts/package.sh
-
-    # ensure the script uses the rsync package from nixpkgs
-    substituteInPlace ../scripts/package.sh --replace "rsync" "${rsync}/bin/rsync"
-
-
-    # the npm build step only runs typescript
-    # run this step directly so it doesn't try and fail to download the unnecessary node_modules, etc.
-    substituteInPlace ./sites/CMakeLists.txt --replace "npm install" "npm run build"
-
-    # remove the vendored catch2
-    rm -rf tests/src/vendor/catch
-
-    # link the catch2 sources from nixpkgs
-    ln -sf ${catch2.src} tests/src/vendor/catch
-  '';
-
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
-
-  postInstall = ''
-    # move the binaries to the share/Grabber folder so
-    # some relative links can be resolved (e.g. settings.ini)
-    mv $out/bin/* $out/share/Grabber/
-
-    cd ../..
-    # run the package.sh with $out/share/Grabber as the $APP_DIR
-    sh ./scripts/package.sh $out/share/Grabber
-
-    # add symlinks for the binaries to $out/bin
-    ln -s $out/share/Grabber/Grabber $out/bin/Grabber
-    ln -s $out/share/Grabber/Grabber-cli $out/bin/Grabber-cli
-  '';
-
-  sourceRoot = "${src.name}/src";
-
-  meta = with lib; {
-    description = "Very customizable imageboard/booru downloader with powerful filenaming features";
-    license = licenses.asl20;
-    homepage = "https://bionus.github.io/imgbrd-grabber/";
-    mainProgram = "Grabber";
-    maintainers = [ maintainers.evanjs ];
-  };
-}
diff --git a/pkgs/by-name/im/imgbrd-grabber/package.nix b/pkgs/by-name/im/imgbrd-grabber/package.nix
new file mode 100644
index 000000000000..a3f083633bbe
--- /dev/null
+++ b/pkgs/by-name/im/imgbrd-grabber/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  makeWrapper,
+  catch2,
+  nodejs,
+  libpulseaudio,
+  openssl,
+  rsync,
+  typescript,
+  qt6,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "imgbrd-grabber";
+  version = "7.12.2";
+
+  src = fetchFromGitHub {
+    owner = "Bionus";
+    repo = "imgbrd-grabber";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-6XfIaASfbvdPovtdDEJtsk4pEL4Dhmyq8ml4X7KZ4DE=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs =
+    with qt6;
+    [
+      qtbase
+      qtdeclarative
+      qttools
+      qtnetworkauth
+      qtmultimedia
+    ]
+    ++ [
+      openssl
+      libpulseaudio
+      typescript
+      nodejs
+    ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    qt6.wrapQtAppsHook
+    cmake
+  ];
+
+  extraOutputsToLink = [ "doc" ];
+
+  preBuild = ''
+    export HOME=$TMPDIR
+
+    # the package.sh script provides some install helpers
+    # using this might make it easier to maintain/less likely for the
+    # install phase to fail across version bumps
+    patchShebangs ../scripts/package.sh
+  '';
+
+  postPatch = ''
+
+    # ensure the script uses the rsync package from nixpkgs
+    substituteInPlace ../scripts/package.sh --replace-fail "rsync" "${lib.getExe rsync}"
+
+
+    # the npm build step only runs typescript
+    # run this step directly so it doesn't try and fail to download the unnecessary node_modules, etc.
+    substituteInPlace ./sites/CMakeLists.txt --replace-fail "npm install" "npm run build"
+
+    # link the catch2 sources from nixpkgs
+    ln -sf ${catch2.src} tests/src/
+  '';
+
+  postInstall = ''
+    # move the binaries to the share/Grabber folder so
+    # some relative links can be resolved (e.g. settings.ini)
+    mv $out/bin/* $out/share/Grabber/
+
+    cd ../..
+    # run the package.sh with $out/share/Grabber as the $APP_DIR
+    sh ./scripts/package.sh $out/share/Grabber
+
+    # add symlinks for the binaries to $out/bin
+    ln -s $out/share/Grabber/Grabber $out/bin/Grabber
+    ln -s $out/share/Grabber/Grabber-cli $out/bin/Grabber-cli
+  '';
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  meta = {
+    description = "Very customizable imageboard/booru downloader with powerful filenaming features";
+    license = lib.licenses.asl20;
+    homepage = "https://bionus.github.io/imgbrd-grabber/";
+    mainProgram = "Grabber";
+    maintainers = with lib.maintainers; [
+      evanjs
+      luftmensch-luftmensch
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 160b65391fea..1b665ba936db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31925,8 +31925,6 @@ with pkgs;
 
   img2pdf = with python3Packages; toPythonApplication img2pdf;
 
-  imgbrd-grabber = qt5.callPackage ../applications/graphics/imgbrd-grabber { };
-
   imgcat = callPackage ../applications/graphics/imgcat { };
 
   img-cat = callPackage ../applications/graphics/img-cat { };
