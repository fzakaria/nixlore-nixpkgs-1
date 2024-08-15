From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] godot_4: migrate to pkgs/by-name
Date: Thu, 15 Aug 2024 13:59:35 +0000
Message-ID: <334868.patch.1747d9a68bb0@nixpkgs.nixlore.dev>
In-Reply-To: <334868@nixpkgs.nixlore.dev>
References: <334868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334868/commits/1747d9a68bb06ca76381a16e25f8fde52c72b098
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godot_4/package.nix        | 180 +++++++++++++++++++++
 pkgs/development/tools/godot/4/default.nix | 180 ---------------------
 pkgs/top-level/all-packages.nix            |   2 -
 3 files changed, 180 insertions(+), 182 deletions(-)
 create mode 100644 pkgs/by-name/go/godot_4/package.nix
 delete mode 100644 pkgs/development/tools/godot/4/default.nix

diff --git a/pkgs/by-name/go/godot_4/package.nix b/pkgs/by-name/go/godot_4/package.nix
new file mode 100644
index 000000000000..2afce44d9e28
--- /dev/null
+++ b/pkgs/by-name/go/godot_4/package.nix
@@ -0,0 +1,180 @@
+{
+  alsa-lib,
+  autoPatchelfHook,
+  dbus,
+  fetchFromGitHub,
+  fontconfig,
+  installShellFiles,
+  lib,
+  libGL,
+  libpulseaudio,
+  libX11,
+  libXcursor,
+  libXext,
+  libXfixes,
+  libXi,
+  libXinerama,
+  libxkbcommon,
+  libXrandr,
+  libXrender,
+  pkg-config,
+  scons,
+  speechd-minimal,
+  stdenv,
+  udev,
+  vulkan-loader,
+  withDbus ? true,
+  withDebug ? false,
+  withFontconfig ? true,
+  withPlatform ? "linuxbsd",
+  withPrecision ? "single",
+  withPulseaudio ? true,
+  withSpeechd ? true,
+  withTarget ? "editor",
+  withTouch ? true,
+  withUdev ? true,
+}:
+
+assert lib.asserts.assertOneOf "withPrecision" withPrecision [
+  "single"
+  "double"
+];
+
+let
+  mkSconsFlagsFromAttrSet = lib.mapAttrsToList (
+    k: v: if builtins.isString v then "${k}=${v}" else "${k}=${builtins.toJSON v}"
+  );
+in
+stdenv.mkDerivation rec {
+  pname = "godot4";
+  version = "4.2.2-stable";
+  commitHash = "15073afe3856abd2aa1622492fe50026c7d63dc1";
+
+  src = fetchFromGitHub {
+    owner = "godotengine";
+    repo = "godot";
+    rev = commitHash;
+    hash = "sha256-anJgPEeHIW2qIALMfPduBVgbYYyz1PWCmPsZZxS9oHI=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  # Set the build name which is part of the version. In official downloads, this
+  # is set to 'official'. When not specified explicitly, it is set to
+  # 'custom_build'. Other platforms packaging Godot (Gentoo, Arch, Flatpack
+  # etc.) usually set this to their name as well.
+  #
+  # See also 'methods.py' in the Godot repo and 'build' in
+  # https://docs.godotengine.org/en/stable/classes/class_engine.html#class-engine-method-get-version-info
+  BUILD_NAME = "nixpkgs";
+
+  # Required for the commit hash to be included in the version number.
+  #
+  # `methods.py` reads the commit hash from `.git/HEAD` and manually follows
+  # refs. Since we just write the hash directly, there is no need to emulate any
+  # other parts of the .git directory.
+  #
+  # See also 'hash' in
+  # https://docs.godotengine.org/en/stable/classes/class_engine.html#class-engine-method-get-version-info
+  preConfigure = ''
+    mkdir -p .git
+    echo ${commitHash} > .git/HEAD
+  '';
+
+  # From: https://github.com/godotengine/godot/blob/4.2.2-stable/SConstruct
+  sconsFlags = mkSconsFlagsFromAttrSet {
+    # Options from 'SConstruct'
+    precision = withPrecision; # Floating-point precision level
+    production = true; # Set defaults to build Godot for use in production
+    platform = withPlatform;
+    target = withTarget;
+    debug_symbols = withDebug;
+
+    # Options from 'platform/linuxbsd/detect.py'
+    dbus = withDbus; # Use D-Bus to handle screensaver and portal desktop settings
+    fontconfig = withFontconfig; # Use fontconfig for system fonts support
+    pulseaudio = withPulseaudio; # Use PulseAudio
+    speechd = withSpeechd; # Use Speech Dispatcher for Text-to-Speech support
+    touch = withTouch; # Enable touch events
+    udev = withUdev; # Use udev for gamepad connection callbacks
+  };
+
+  enableParallelBuilding = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    installShellFiles
+    pkg-config
+    scons
+  ];
+
+  runtimeDependencies =
+    [
+      alsa-lib
+      libGL
+      libX11
+      libXcursor
+      libXext
+      libXfixes
+      libXi
+      libXinerama
+      libxkbcommon
+      libXrandr
+      libXrender
+      vulkan-loader
+    ]
+    ++ lib.optionals withDbus [
+      dbus
+      dbus.lib
+    ]
+    ++ lib.optionals withFontconfig [
+      fontconfig
+      fontconfig.lib
+    ]
+    ++ lib.optionals withPulseaudio [ libpulseaudio ]
+    ++ lib.optionals withSpeechd [ speechd-minimal ]
+    ++ lib.optionals withUdev [ udev ];
+
+  dontStrip = withDebug;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    cp bin/godot.* $out/bin/godot4
+
+    installManPage misc/dist/linux/godot.6
+
+    mkdir -p "$out"/share/{applications,icons/hicolor/scalable/apps}
+    cp misc/dist/linux/org.godotengine.Godot.desktop "$out/share/applications/org.godotengine.Godot4.desktop"
+    substituteInPlace "$out/share/applications/org.godotengine.Godot4.desktop" \
+      --replace "Exec=godot" "Exec=$out/bin/godot4" \
+      --replace "Godot Engine" "Godot Engine 4"
+    cp icon.svg "$out/share/icons/hicolor/scalable/apps/godot.svg"
+    cp icon.png "$out/share/icons/godot.png"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/godotengine/godot/releases/tag/${version}";
+    description = "Free and Open Source 2D and 3D game engine";
+    homepage = "https://godotengine.org";
+    license = lib.licenses.mit;
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with lib.maintainers; [
+      shiryel
+      superherointj
+    ];
+    mainProgram = "godot4";
+  };
+}
diff --git a/pkgs/development/tools/godot/4/default.nix b/pkgs/development/tools/godot/4/default.nix
deleted file mode 100644
index 2afce44d9e28..000000000000
--- a/pkgs/development/tools/godot/4/default.nix
+++ /dev/null
@@ -1,180 +0,0 @@
-{
-  alsa-lib,
-  autoPatchelfHook,
-  dbus,
-  fetchFromGitHub,
-  fontconfig,
-  installShellFiles,
-  lib,
-  libGL,
-  libpulseaudio,
-  libX11,
-  libXcursor,
-  libXext,
-  libXfixes,
-  libXi,
-  libXinerama,
-  libxkbcommon,
-  libXrandr,
-  libXrender,
-  pkg-config,
-  scons,
-  speechd-minimal,
-  stdenv,
-  udev,
-  vulkan-loader,
-  withDbus ? true,
-  withDebug ? false,
-  withFontconfig ? true,
-  withPlatform ? "linuxbsd",
-  withPrecision ? "single",
-  withPulseaudio ? true,
-  withSpeechd ? true,
-  withTarget ? "editor",
-  withTouch ? true,
-  withUdev ? true,
-}:
-
-assert lib.asserts.assertOneOf "withPrecision" withPrecision [
-  "single"
-  "double"
-];
-
-let
-  mkSconsFlagsFromAttrSet = lib.mapAttrsToList (
-    k: v: if builtins.isString v then "${k}=${v}" else "${k}=${builtins.toJSON v}"
-  );
-in
-stdenv.mkDerivation rec {
-  pname = "godot4";
-  version = "4.2.2-stable";
-  commitHash = "15073afe3856abd2aa1622492fe50026c7d63dc1";
-
-  src = fetchFromGitHub {
-    owner = "godotengine";
-    repo = "godot";
-    rev = commitHash;
-    hash = "sha256-anJgPEeHIW2qIALMfPduBVgbYYyz1PWCmPsZZxS9oHI=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  # Set the build name which is part of the version. In official downloads, this
-  # is set to 'official'. When not specified explicitly, it is set to
-  # 'custom_build'. Other platforms packaging Godot (Gentoo, Arch, Flatpack
-  # etc.) usually set this to their name as well.
-  #
-  # See also 'methods.py' in the Godot repo and 'build' in
-  # https://docs.godotengine.org/en/stable/classes/class_engine.html#class-engine-method-get-version-info
-  BUILD_NAME = "nixpkgs";
-
-  # Required for the commit hash to be included in the version number.
-  #
-  # `methods.py` reads the commit hash from `.git/HEAD` and manually follows
-  # refs. Since we just write the hash directly, there is no need to emulate any
-  # other parts of the .git directory.
-  #
-  # See also 'hash' in
-  # https://docs.godotengine.org/en/stable/classes/class_engine.html#class-engine-method-get-version-info
-  preConfigure = ''
-    mkdir -p .git
-    echo ${commitHash} > .git/HEAD
-  '';
-
-  # From: https://github.com/godotengine/godot/blob/4.2.2-stable/SConstruct
-  sconsFlags = mkSconsFlagsFromAttrSet {
-    # Options from 'SConstruct'
-    precision = withPrecision; # Floating-point precision level
-    production = true; # Set defaults to build Godot for use in production
-    platform = withPlatform;
-    target = withTarget;
-    debug_symbols = withDebug;
-
-    # Options from 'platform/linuxbsd/detect.py'
-    dbus = withDbus; # Use D-Bus to handle screensaver and portal desktop settings
-    fontconfig = withFontconfig; # Use fontconfig for system fonts support
-    pulseaudio = withPulseaudio; # Use PulseAudio
-    speechd = withSpeechd; # Use Speech Dispatcher for Text-to-Speech support
-    touch = withTouch; # Enable touch events
-    udev = withUdev; # Use udev for gamepad connection callbacks
-  };
-
-  enableParallelBuilding = true;
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    installShellFiles
-    pkg-config
-    scons
-  ];
-
-  runtimeDependencies =
-    [
-      alsa-lib
-      libGL
-      libX11
-      libXcursor
-      libXext
-      libXfixes
-      libXi
-      libXinerama
-      libxkbcommon
-      libXrandr
-      libXrender
-      vulkan-loader
-    ]
-    ++ lib.optionals withDbus [
-      dbus
-      dbus.lib
-    ]
-    ++ lib.optionals withFontconfig [
-      fontconfig
-      fontconfig.lib
-    ]
-    ++ lib.optionals withPulseaudio [ libpulseaudio ]
-    ++ lib.optionals withSpeechd [ speechd-minimal ]
-    ++ lib.optionals withUdev [ udev ];
-
-  dontStrip = withDebug;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/bin"
-    cp bin/godot.* $out/bin/godot4
-
-    installManPage misc/dist/linux/godot.6
-
-    mkdir -p "$out"/share/{applications,icons/hicolor/scalable/apps}
-    cp misc/dist/linux/org.godotengine.Godot.desktop "$out/share/applications/org.godotengine.Godot4.desktop"
-    substituteInPlace "$out/share/applications/org.godotengine.Godot4.desktop" \
-      --replace "Exec=godot" "Exec=$out/bin/godot4" \
-      --replace "Godot Engine" "Godot Engine 4"
-    cp icon.svg "$out/share/icons/hicolor/scalable/apps/godot.svg"
-    cp icon.png "$out/share/icons/godot.png"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    changelog = "https://github.com/godotengine/godot/releases/tag/${version}";
-    description = "Free and Open Source 2D and 3D game engine";
-    homepage = "https://godotengine.org";
-    license = lib.licenses.mit;
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    maintainers = with lib.maintainers; [
-      shiryel
-      superherointj
-    ];
-    mainProgram = "godot4";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee6ef32d5949..6bc419f3f311 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8277,8 +8277,6 @@ with pkgs;
 
   gocryptfs = callPackage ../tools/filesystems/gocryptfs { };
 
-  godot_4 = callPackage ../development/tools/godot/4 { };
-
   godot3 = callPackage ../development/tools/godot/3 { };
 
   godot3-export-templates = callPackage ../development/tools/godot/3/export-templates.nix { };
