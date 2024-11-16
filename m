From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] the-dark-mod{,-assets}: init at 2.12
Date: Sat, 16 Nov 2024 21:45:40 +0000
Message-ID: <356578.patch.559cab0e33d4@nixpkgs.nixlore.dev>
In-Reply-To: <356578@nixpkgs.nixlore.dev>
References: <356578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356578/commits/559cab0e33d4c4c2305eaa5d5ca185c0ddcedd17
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 fms/consolehistory.dat                        |   0
 fms/training_mission/consolehistory.dat       |   0
 .../th/the-dark-mod-assets/package.nix        |  73 ++++++++
 pkgs/by-name/th/the-dark-mod/package.nix      | 159 ++++++++++++++++++
 pkgs/by-name/th/the-dark-mod/update.sh        |  33 ++++
 savegames/Quicksave.save                      |   0
 6 files changed, 265 insertions(+)
 create mode 100644 fms/consolehistory.dat
 create mode 100644 fms/training_mission/consolehistory.dat
 create mode 100644 pkgs/by-name/th/the-dark-mod-assets/package.nix
 create mode 100644 pkgs/by-name/th/the-dark-mod/package.nix
 create mode 100644 pkgs/by-name/th/the-dark-mod/update.sh
 create mode 100644 savegames/Quicksave.save

diff --git a/fms/consolehistory.dat b/fms/consolehistory.dat
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/fms/training_mission/consolehistory.dat b/fms/training_mission/consolehistory.dat
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/by-name/th/the-dark-mod-assets/package.nix b/pkgs/by-name/th/the-dark-mod-assets/package.nix
new file mode 100644
index 000000000000..1f294edc1390
--- /dev/null
+++ b/pkgs/by-name/th/the-dark-mod-assets/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  curl,
+  xvfb-run,
+  the-dark-mod,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "the-dark-mod-assets";
+  inherit (the-dark-mod) version;
+
+  nativeBuildInputs = [
+    curl
+    xvfb-run # The installer needs an X11 environment even when unattended
+  ];
+
+  dontUnpack = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir build
+    cd build
+
+    # The installer *really* wants to live in a writable directory to dump its files in
+    cp ${lib.getExe the-dark-mod.installer} ./installer
+
+    while true; do
+        code=0
+        xvfb-run ./installer \
+          --unattended \
+          --version "release${builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version}" \
+          || code=$?
+
+        case $code in
+            0) break ;;
+            18) echo "spurious network error; retrying"; continue ;;
+            *) echo "error: failed to install game assets"; exit $code ;;
+        esac
+    done
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # Filter out files:
+    # * That aren't decidedly reproducible (logs, tmpfiles, any installer manifests),
+    # * That we want to build ourselves (executables)
+    # * That we want to replace with our own (darkmod.ini)
+    find . \
+        ! -name "*.log" \
+        ! -path "./.zipsync/*" \
+        ! -name "*.iniz" \
+        ! \( -name "*.exe" -o -executable \) \
+        ! -name "darkmod.ini" \
+        -exec install -Dm644 {} $out/{} \;
+
+    runHook postInstall
+  '';
+
+  outputHashMode = "recursive";
+  outputHashAlgo = "sha256";
+  outputHash = "sha256-W2BzvKCqoIQYCT/U2Jks1ZtewVSo/ucevR67pnqZTvA=";
+
+  meta = {
+    inherit (the-dark-mod.meta) homepage changelog maintainers;
+    description = "Assets for the Dark Mod";
+    license = with lib.licenses; [ cc-by-nc-sa-30 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/th/the-dark-mod/package.nix b/pkgs/by-name/th/the-dark-mod/package.nix
new file mode 100644
index 000000000000..e24853c2cc29
--- /dev/null
+++ b/pkgs/by-name/th/the-dark-mod/package.nix
@@ -0,0 +1,159 @@
+{
+  lib,
+  stdenv,
+  fetchsvn,
+
+  cmake,
+  ninja,
+  xorg,
+  iconConvTools,
+  makeDesktopItem,
+  copyDesktopItems,
+  writableDirWrapper,
+
+  addDriverRunpath,
+  libGL,
+  alsa-lib,
+  makeBinaryWrapper,
+  the-dark-mod-assets,
+}:
+let
+  libPath = lib.makeLibraryPath [
+    # GLFW
+    addDriverRunpath.driverLink
+    libGL
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXext
+    xorg.libXrandr
+    xorg.libXxf86vm
+
+    # OpenAL
+    alsa-lib
+  ];
+
+  gameDir = "\${XDG_DATA_HOME:-$HOME/.local/share}/darkmod";
+
+  description = "Dark and moody stealth game inspired by the Thief series by Looking Glass Studios";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "the-dark-mod";
+  version = "2.12";
+
+  # We use the SVN repo as it contains built static binaries that are not
+  # present in the Git mirror. Currently Nixpkgs only supports a limited set
+  # of packages that can be statically linked (notably excluding ffmpeg, pulseaudio
+  # and pipewire), so we couldn't build everything from scratch even if we want to :(
+  src = fetchsvn {
+    url = "https://svn.thedarkmod.com/publicsvn/darkmod_src/tags/${finalAttrs.version}";
+    rev = "10652";
+    hash = "sha256-jPQWoLlsUQqpBB1BECR9m/p+HwD0jJlpqwUaIqygwP0=";
+  };
+
+  outputs = [
+    "out"
+    "debug"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    makeBinaryWrapper
+    iconConvTools
+    copyDesktopItems
+    writableDirWrapper
+  ];
+
+  buildInputs = [
+    xorg.xorgproto
+    xorg.libX11
+    xorg.libXxf86vm
+    xorg.libXext
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "GAME_DIR" "${placeholder "out"}/bin")
+  ];
+
+  # O_O it installs stuff in buildPhase...
+  preBuild = ''
+    mkdir -p $out/bin
+  '';
+
+  dontUseNinjaInstall = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "the-dark-mod";
+      desktopName = "The Dark Mod";
+      comment = description;
+      icon = "the-dark-mod";
+      exec = "the-dark-mod";
+      categories = [
+        "Game"
+        "ActionGame"
+        "AdventureGame"
+        "RolePlaying"
+      ];
+      keywords = [
+        "Stealth"
+        "Steampunk"
+        "Thief"
+      ];
+      prefersNonDefaultGPU = true;
+    })
+  ];
+
+  postInstall = ''
+    icoFileToHiColorTheme ${the-dark-mod-assets}/darkmod.ico the-dark-mod $out
+  '';
+
+  postFixup = ''
+    moveToOutput bin/thedarkmod.x64.debug $debug
+    mv $out/bin/thedarkmod.x64 $out/bin/the-dark-mod
+
+    wrapProgramInWritableDir $out/bin/the-dark-mod '${gameDir}' \
+      --prefix LD_LIBRARY_PATH : ${libPath} \
+      --set ALSOFT_CONF ${the-dark-mod-assets}/alsoft.ini \
+      --add-flags '+set fs_basepath "${the-dark-mod-assets}"' \
+      --add-flags '+set fs_savepath "${gameDir}"' \
+      --add-flags '+set fs_modSavePath "${gameDir}/fms"'
+  '';
+
+  passthru.installer = stdenv.mkDerivation {
+    pname = "the-dark-mod-installer";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${finalAttrs.src.name}/tdm_installer";
+
+    nativeBuildInputs = [
+      cmake
+      ninja
+    ];
+    buildInputs = [
+      xorg.libX11
+      xorg.libXext
+    ];
+
+    installPhase = ''
+      runHook preInstall
+      install -Dm755 tdm_installer.linux64 -t $out/bin
+      runHook postInstall
+    '';
+
+    meta.mainProgram = "tdm_installer.linux64";
+  };
+
+  meta = {
+    inherit description;
+    homepage = "https://www.thedarkmod.com/";
+    changelog = "https://wiki.thedarkmod.com/index.php?title=What%27s_new_in_TDM_${finalAttrs.version}";
+    license = with lib.licenses; [
+      gpl3Plus # Portions based on Doom 3
+      bsd3 # Original code
+    ];
+    # Other Linux platforms may work (including i686-linux) but are not officially supported
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "the-dark-mod";
+  };
+})
diff --git a/pkgs/by-name/th/the-dark-mod/update.sh b/pkgs/by-name/th/the-dark-mod/update.sh
new file mode 100644
index 000000000000..aa56780f7ed3
--- /dev/null
+++ b/pkgs/by-name/th/the-dark-mod/update.sh
@@ -0,0 +1,33 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p subversion common-updater-scripts
+
+attr=the-dark-mod
+svnUrl=https://svn.thedarkmod.com/publicsvn/darkmod_src/tags
+
+versions=$(svn list $svnUrl | rg "^\d+.\d+/\$" | tr -d '/')
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; $attr.version" | tr -d '"')
+
+echo "Current TDM version: $currentVersion"
+for version in $versions; do
+  [ "$version" = "$(printf '%s\n%s' "$version" "$currentVersion" | sort -V | head -n1)" ] && continue
+
+  echo "New version found: $version";
+  rev=$(svn info $svnUrl/$version --show-item last-changed-revision)
+
+  echo "Updating engine";
+  update-source-version "$attr-unwrapped" "$version" --rev="$rev"
+
+  echo "Updating assets";
+  oldAssetsHash=$(nix-instantiate --eval --strict -A "the-dark-mod-assets.drvAttrs.outputHash" | tr -d '"')
+  nix-build --no-out-link -A "the-dark-mod-assets" 2>&1 | tee assets.log
+  newAssetsHash=$(grep -P --only-matching  "got: +.+[:-]\K.+" assets.log)
+
+  sed -i.cmp 's,$oldAssetsHash,$newAssetsHash,' pkgs/by-name/th/the-dark-mod-assets/package.nix
+
+  echo "Update complete!";
+
+  exit 0
+done
+
+echo "Already at latest version"
+
diff --git a/savegames/Quicksave.save b/savegames/Quicksave.save
new file mode 100644
index 000000000000..e69de29bb2d1
