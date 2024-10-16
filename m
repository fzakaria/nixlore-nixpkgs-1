From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam (and friends): migrate to by-name, small cleanups all over
Date: Wed, 16 Oct 2024 18:52:27 +0000
Message-ID: <349109.patch.5c33791df304@nixpkgs.nixlore.dev>
In-Reply-To: <349109@nixpkgs.nixlore.dev>
References: <349109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349109/commits/5c33791df3046a15de4969fb110129cfa2fe492c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rename "steam-original" or "steam" to "steam-unwrapped", as that's what it is
- rename "steam-fhsenv" to "steam", as that's what you actually want
- remove some no-longer-relevant hacks
---
 nixos/modules/hardware/steam-hardware.nix   |   2 +-
 pkgs/by-name/st/steam-unwrapped/package.nix |  43 ++++++
 pkgs/by-name/st/steam-unwrapped/update.py   |  31 +++++
 pkgs/by-name/st/steam/package.nix           | 141 ++++++++++++++++++++
 pkgs/by-name/st/steamcmd/package.nix        |  47 +++++++
 pkgs/by-name/st/steamcmd/steamcmd.sh        |  27 ++++
 pkgs/games/steam/build-wrapped.sh           |  47 -------
 pkgs/games/steam/default.nix                |  25 ----
 pkgs/games/steam/fhsenv.nix                 | 141 --------------------
 pkgs/games/steam/steam.nix                  |  55 --------
 pkgs/games/steam/steamcmd.nix               |  47 -------
 pkgs/games/steam/steamcmd.sh                |  27 ----
 pkgs/games/steam/update-bootstrap.py        |  31 -----
 pkgs/top-level/aliases.nix                  |   7 +
 pkgs/top-level/all-packages.nix             |  11 +-
 pkgs/top-level/packages-config.nix          |   1 -
 16 files changed, 301 insertions(+), 382 deletions(-)
 create mode 100644 pkgs/by-name/st/steam-unwrapped/package.nix
 create mode 100755 pkgs/by-name/st/steam-unwrapped/update.py
 create mode 100644 pkgs/by-name/st/steam/package.nix
 create mode 100644 pkgs/by-name/st/steamcmd/package.nix
 create mode 100644 pkgs/by-name/st/steamcmd/steamcmd.sh
 delete mode 100644 pkgs/games/steam/build-wrapped.sh
 delete mode 100644 pkgs/games/steam/default.nix
 delete mode 100644 pkgs/games/steam/fhsenv.nix
 delete mode 100644 pkgs/games/steam/steam.nix
 delete mode 100644 pkgs/games/steam/steamcmd.nix
 delete mode 100644 pkgs/games/steam/steamcmd.sh
 delete mode 100755 pkgs/games/steam/update-bootstrap.py

diff --git a/nixos/modules/hardware/steam-hardware.nix b/nixos/modules/hardware/steam-hardware.nix
index aed008b588e8..bd1e6ae8f708 100644
--- a/nixos/modules/hardware/steam-hardware.nix
+++ b/nixos/modules/hardware/steam-hardware.nix
@@ -16,7 +16,7 @@ in
 
   config = lib.mkIf cfg.enable {
     services.udev.packages = [
-      pkgs.steamPackages.steam
+      pkgs.steam-unwrapped
     ];
 
     # The uinput module needs to be loaded in order to trigger the udev rules
diff --git a/pkgs/by-name/st/steam-unwrapped/package.nix b/pkgs/by-name/st/steam-unwrapped/package.nix
new file mode 100644
index 000000000000..aff83ec2ef55
--- /dev/null
+++ b/pkgs/by-name/st/steam-unwrapped/package.nix
@@ -0,0 +1,43 @@
+{ lib, stdenv, fetchurl, bash }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "steam-unwrapped";
+  version = "1.0.0.81";
+
+  src = fetchurl {
+    # use archive url so the tarball doesn't 404 on a new release
+    url = "https://repo.steampowered.com/steam/archive/stable/steam_${finalAttrs.version}.tar.gz";
+    hash = "sha256-Gia5182s4J4E3Ia1EeC5kjJX9mSltsr+b+1eRtEXtPk=";
+  };
+
+  makeFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
+
+  postInstall = ''
+    rm $out/bin/steamdeps
+
+    # install udev rules
+    mkdir -p $out/etc/udev/rules.d/
+    cp ./subprojects/steam-devices/*.rules $out/etc/udev/rules.d/
+    substituteInPlace $out/etc/udev/rules.d/60-steam-input.rules \
+      --replace "/bin/sh" "${bash}/bin/bash"
+
+    # this just installs a link, "steam.desktop -> /lib/steam/steam.desktop"
+    rm $out/share/applications/steam.desktop
+    sed -e 's,/usr/bin/steam,steam,g' steam.desktop > $out/share/applications/steam.desktop
+  '';
+
+  passthru.updateScript = ./update.py;
+
+  meta = with lib; {
+    description = "Digital distribution platform";
+    longDescription = ''
+      Steam is a video game digital distribution service and storefront from Valve.
+
+      To install on NixOS, please use the option `programs.steam.enable = true`.
+    '';
+    homepage = "https://store.steampowered.com/";
+    license = licenses.unfreeRedistributable;
+    maintainers = lib.teams.steam.members ++ [ lib.maintainers.jagajaga ];
+    mainProgram = "steam";
+  };
+})
diff --git a/pkgs/by-name/st/steam-unwrapped/update.py b/pkgs/by-name/st/steam-unwrapped/update.py
new file mode 100755
index 000000000000..e49014fee899
--- /dev/null
+++ b/pkgs/by-name/st/steam-unwrapped/update.py
@@ -0,0 +1,31 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure --keep NIX_PATH -i python3 -p git nix-update "python3.withPackages (ps: [ ps.beautifulsoup4 ps.requests ])"
+
+import sys
+import re
+import requests
+import subprocess
+from bs4 import BeautifulSoup
+
+VERSION_PATTERN = re.compile(r'^steam_(?P<ver>(\d+\.)+)tar.gz$')
+
+found_versions = []
+response = requests.get("https://repo.steampowered.com/steam/archive/stable/")
+soup = BeautifulSoup (response.text, "html.parser")
+for a in soup.find_all("a"):
+    href = a["href"]
+    if not href.endswith(".tar.gz"):
+        continue
+
+    match = VERSION_PATTERN.match(href)
+    if match is not None:
+        version = match.groupdict()["ver"][0:-1]
+        found_versions.append(version)
+
+if len(found_versions) == 0:
+    print("Failed to find available versions!", file=sys.stderr)
+    sys.exit(1)
+
+found_versions.sort()
+subprocess.run(["nix-update", "--version", found_versions[-1], "steam-unwrapped"])
+found_versions[0]
diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
new file mode 100644
index 000000000000..bc727e0ebfc5
--- /dev/null
+++ b/pkgs/by-name/st/steam/package.nix
@@ -0,0 +1,141 @@
+{
+  lib,
+  steam-unwrapped,
+  buildFHSEnv,
+  writeShellScript,
+  extraPkgs ? pkgs: [ ], # extra packages to add to targetPkgs
+  extraLibraries ? pkgs: [ ], # extra packages to add to multiPkgs
+  extraProfile ? "", # string to append to profile
+  extraPreBwrapCmds ? "", # extra commands to run before calling bubblewrap
+  extraBwrapArgs ? [ ], # extra arguments to pass to bubblewrap (real default is at usage site)
+  extraArgs ? "", # arguments to always pass to steam
+  extraEnv ? { }, # Environment variables to pass to Steam
+}:
+let
+  steamEnv = { name, runScript, passthru ? {}, meta ? {} }:
+  buildFHSEnv {
+    inherit name runScript passthru meta;
+
+    multiArch = true;
+    includeClosures = true;
+
+    # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#command-line-tools
+    targetPkgs = pkgs: with pkgs; [
+      steam-unwrapped
+
+      bash
+      coreutils
+      file
+      lsb-release  # not documented, called from Big Picture
+      pciutils  # not documented, complains about lspci on startup
+      glibc_multi.bin
+      xz
+      zenity
+
+      # Steam expects it to be /sbin specifically
+      (pkgs.runCommand "sbin-ldconfig" {} ''
+        mkdir -p $out/sbin
+        ln -s /bin/ldconfig $out/sbin/ldconfig
+      '')
+
+      # crashes on startup if it can't find libX11 locale files
+      (pkgs.runCommand "xorg-locale" {} ''
+        mkdir -p $out
+        ln -s ${xorg.libX11}/share $out/share
+      '')
+    ] ++ extraPkgs pkgs;
+
+    # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#shared-libraries
+    multiPkgs = pkgs: with pkgs; [
+      glibc
+      libxcrypt
+      libGL
+
+      libdrm
+      mesa  # for libgbm
+      udev
+      libudev0-shim
+      libva
+      vulkan-loader
+
+      networkmanager  # not documented, used for network status things in Big Picture
+                      # FIXME: figure out how to only build libnm?
+      libcap  # not documented, required by srt-bwrap
+    ] ++ extraLibraries pkgs;
+
+    extraInstallCommands = lib.optionalString (steam-unwrapped != null) ''
+      ln -s ${steam-unwrapped}/share $out/share
+    '';
+
+    profile = ''
+      # prevents log spam from SteamRT GTK trying to load host GIO modules
+      unset GIO_EXTRA_MODULES
+
+      # udev event notifications don't work reliably inside containers.
+      # SDL2 already tries to automatically detect flatpak and pressure-vessel
+      # and falls back to inotify-based discovery [1]. We make SDL2 do the
+      # same by telling it explicitly.
+      #
+      # [1] <https://github.com/libsdl-org/SDL/commit/8e2746cfb6e1f1a1da5088241a1440fd2535e321>
+      export SDL_JOYSTICK_DISABLE_UDEV=1
+
+      # This is needed for IME (e.g. iBus, fcitx5) to function correctly on non-CJK locales
+      # https://github.com/ValveSoftware/steam-for-linux/issues/781#issuecomment-2004757379
+      export GTK_IM_MODULE='xim'
+
+      # See https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#graphics-driver
+      export LIBGL_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
+      export __EGL_VENDOR_LIBRARY_DIRS=/run/opengl-driver/share/glvnd/egl_vendor.d:/run/opengl-driver-32/share/glvnd/egl_vendor.d
+      export LIBVA_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
+      export VDPAU_DRIVER_PATH=/run/opengl-driver/lib/vdpau:/run/opengl-driver-32/lib/vdpau
+
+      set -a
+      ${lib.toShellVars extraEnv}
+      set +a
+
+      ${extraProfile}
+    '';
+
+    privateTmp = true;
+
+    inherit extraPreBwrapCmds;
+
+    extraBwrapArgs = [
+      # Steam will dump crash reports here, make those more accessible
+      "--bind-try /tmp/dumps /tmp/dumps"
+    ] ++ extraBwrapArgs;
+  };
+in steamEnv {
+  name = "steam";
+
+  runScript = writeShellScript "steam-wrapped" ''
+    exec steam ${extraArgs} "$@"
+  '';
+
+  passthru.run = steamEnv {
+    name = "steam-run";
+
+    runScript = writeShellScript "steam-run" ''
+      if [ $# -eq 0 ]; then
+        echo "Usage: steam-run command-to-run args..." >&2
+        exit 1
+      fi
+
+      exec "$@"
+    '';
+
+    meta = (steam-unwrapped.meta or {}) // {
+      description = "Run commands in the same FHS environment that is used for Steam";
+      mainProgram = "steam-run";
+      name = "steam-run";
+      # steam-run itself is just a script that lives in nixpkgs (which is licensed under MIT).
+      # steam is a dependency and already unfree, so normal steam-run will not install without
+      # allowing unfree packages or appropriate `allowUnfreePredicate` rules.
+      license = lib.licenses.mit;
+    };
+  };
+
+  meta = (steam-unwrapped.meta or {}) // {
+    description = "Steam dependencies (dummy package, do not use)";
+  };
+}
diff --git a/pkgs/by-name/st/steamcmd/package.nix b/pkgs/by-name/st/steamcmd/package.nix
new file mode 100644
index 000000000000..69d5cd8a7863
--- /dev/null
+++ b/pkgs/by-name/st/steamcmd/package.nix
@@ -0,0 +1,47 @@
+{ lib, stdenv, fetchurl, steam-run, bash, coreutils
+, steamRoot ? "~/.local/share/Steam"
+}:
+
+stdenv.mkDerivation {
+  pname = "steamcmd";
+  version = "20180104"; # According to steamcmd_linux.tar.gz mtime
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20240521141411/https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz";
+    hash = "sha256-zr8ARr/QjPRdprwJSuR6o56/QVXl7eQTc7V5uPEHHnw=";
+  };
+
+  # The source tarball does not have a single top-level directory.
+  preUnpack = ''
+    mkdir $name
+    cd $name
+    sourceRoot=.
+  '';
+
+  buildInputs = [ bash steam-run ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share/steamcmd/linux32
+    install -Dm755 steamcmd.sh $out/share/steamcmd/steamcmd.sh
+    install -Dm755 linux32/* $out/share/steamcmd/linux32
+
+    mkdir -p $out/bin
+    substitute ${./steamcmd.sh} $out/bin/steamcmd \
+      --subst-var out \
+      --subst-var-by coreutils ${coreutils} \
+      --subst-var-by steamRoot "${steamRoot}" \
+      --subst-var-by steamRun ${steam-run}
+    chmod 0755 $out/bin/steamcmd
+  '';
+
+  meta = with lib; {
+    homepage = "https://developer.valvesoftware.com/wiki/SteamCMD";
+    description = "Steam command-line tools";
+    mainProgram = "steamcmd";
+    platforms = platforms.linux;
+    license = licenses.unfreeRedistributable;
+    maintainers = with maintainers; [ tadfisher ];
+  };
+}
diff --git a/pkgs/by-name/st/steamcmd/steamcmd.sh b/pkgs/by-name/st/steamcmd/steamcmd.sh
new file mode 100644
index 000000000000..588badb41a1a
--- /dev/null
+++ b/pkgs/by-name/st/steamcmd/steamcmd.sh
@@ -0,0 +1,27 @@
+#!@bash@/bin/bash -e
+
+# Always run steamcmd in the user's Steam root.
+STEAMROOT=@steamRoot@
+
+# Add coreutils to PATH for mkdir, ln and cp used below
+PATH=$PATH${PATH:+:}@coreutils@/bin
+
+# Create a facsimile Steam root if it doesn't exist.
+if [ ! -e "$STEAMROOT" ]; then
+  mkdir -p "$STEAMROOT"/{appcache,config,logs,Steamapps/common}
+  mkdir -p ~/.steam
+  ln -sf "$STEAMROOT" ~/.steam/root
+  ln -sf "$STEAMROOT" ~/.steam/steam
+fi
+
+# Copy the system steamcmd install to the Steam root. If we don't do
+# this, steamcmd assumes the path to `steamcmd` is the Steam root.
+# Note that symlinks don't work here.
+if [ ! -e "$STEAMROOT/steamcmd.sh" ]; then
+  mkdir -p "$STEAMROOT/linux32"
+  # steamcmd.sh will replace these on first use
+  cp @out@/share/steamcmd/steamcmd.sh "$STEAMROOT/."
+  cp @out@/share/steamcmd/linux32/* "$STEAMROOT/linux32/."
+fi
+
+@steamRun@/bin/steam-run "$STEAMROOT/steamcmd.sh" "$@"
diff --git a/pkgs/games/steam/build-wrapped.sh b/pkgs/games/steam/build-wrapped.sh
deleted file mode 100644
index ddf974671a03..000000000000
--- a/pkgs/games/steam/build-wrapped.sh
+++ /dev/null
@@ -1,47 +0,0 @@
-source $stdenv/setup
-
-outp=$out/lib/steam-runtime
-
-buildDir() {
-  paths="$1"
-  pkgs="$2"
-
-  for pkg in $pkgs; do
-    echo "adding package $pkg"
-    for path in $paths; do
-      if [ -d $pkg/$path ]; then
-        cd $pkg/$path
-        for file in *; do
-          found=""
-          for i in $paths; do
-            if [ -e "$outp/$i/$file" ]; then
-              found=1
-              break
-            fi
-          done
-          if [ -z "$found" ]; then
-            mkdir -p $outp/$path
-            ln -s "$pkg/$path/$file" $outp/$path
-            sovers=$(echo $file | perl -ne 'print if s/.*?\.so\.(.*)/\1/')
-            if [ ! -z "$sovers" ]; then
-              fname=''${file%.''${sovers}}
-              for ver in ''${sovers//./ }; do
-                found=""
-                for i in $paths; do
-                  if [ -e "$outp/$i/$fname" ]; then
-                    found=1
-                    break
-                  fi
-                done
-                [ -n "$found" ] || ln -s "$pkg/$path/$file" "$outp/$path/$fname"
-                fname="$fname.$ver"
-              done
-            fi
-          fi
-        done
-      fi
-    done
-  done
-}
-
-eval "$installPhase"
diff --git a/pkgs/games/steam/default.nix b/pkgs/games/steam/default.nix
deleted file mode 100644
index ee2b72be5400..000000000000
--- a/pkgs/games/steam/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ makeScopeWithSplicing', generateSplicesForMkScope
-, stdenv
-}:
-
-let
-  steamPackagesFun = self: let
-    inherit (self) callPackage;
-  in rec {
-    steamArch = if stdenv.hostPlatform.system == "x86_64-linux" then "amd64"
-                else if stdenv.hostPlatform.system == "i686-linux" then "i386"
-                else throw "Unsupported platform: ${stdenv.hostPlatform.system}";
-
-    steam = callPackage ./steam.nix { };
-    steam-fhsenv = callPackage ./fhsenv.nix {};
-
-    # This has to exist so Hydra tries to build all of Steam's dependencies.
-    # FIXME: Maybe we should expose it as something more generic?
-    steam-fhsenv-without-steam = steam-fhsenv.override { steam = null; };
-
-    steamcmd = callPackage ./steamcmd.nix { };
-  };
-in makeScopeWithSplicing' {
-  otherSplices = generateSplicesForMkScope "steamPackages";
-  f = steamPackagesFun;
-}
diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
deleted file mode 100644
index 1eb6dffd3a39..000000000000
--- a/pkgs/games/steam/fhsenv.nix
+++ /dev/null
@@ -1,141 +0,0 @@
-{
-  lib,
-  steam,
-  buildFHSEnv,
-  writeShellScript,
-  extraPkgs ? pkgs: [ ], # extra packages to add to targetPkgs
-  extraLibraries ? pkgs: [ ], # extra packages to add to multiPkgs
-  extraProfile ? "", # string to append to profile
-  extraPreBwrapCmds ? "", # extra commands to run before calling bubblewrap
-  extraBwrapArgs ? [ ], # extra arguments to pass to bubblewrap (real default is at usage site)
-  extraArgs ? "", # arguments to always pass to steam
-  extraEnv ? { }, # Environment variables to pass to Steam
-}:
-let
-  steamEnv = { name, runScript, passthru ? {}, meta ? {} }:
-  buildFHSEnv {
-    inherit name runScript passthru meta;
-
-    multiArch = true;
-    includeClosures = true;
-
-    # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#command-line-tools
-    targetPkgs = pkgs: with pkgs; [
-      steam
-
-      bash
-      coreutils
-      file
-      lsb-release  # not documented, called from Big Picture
-      pciutils  # not documented, complains about lspci on startup
-      glibc_multi.bin
-      xz
-      zenity
-
-      # Steam expects it to be /sbin specifically
-      (pkgs.runCommand "sbin-ldconfig" {} ''
-        mkdir -p $out/sbin
-        ln -s /bin/ldconfig $out/sbin/ldconfig
-      '')
-
-      # crashes on startup if it can't find libX11 locale files
-      (pkgs.runCommand "xorg-locale" {} ''
-        mkdir -p $out
-        ln -s ${xorg.libX11}/share $out/share
-      '')
-    ] ++ extraPkgs pkgs;
-
-    # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#shared-libraries
-    multiPkgs = pkgs: with pkgs; [
-      glibc
-      libxcrypt
-      libGL
-
-      libdrm
-      mesa  # for libgbm
-      udev
-      libudev0-shim
-      libva
-      vulkan-loader
-
-      networkmanager  # not documented, used for network status things in Big Picture
-                      # FIXME: figure out how to only build libnm?
-      libcap  # not documented, required by srt-bwrap
-    ] ++ extraLibraries pkgs;
-
-    extraInstallCommands = lib.optionalString (steam != null) ''
-      ln -s ${steam}/share $out/share
-    '';
-
-    profile = ''
-      # prevents log spam from SteamRT GTK trying to load host GIO modules
-      unset GIO_EXTRA_MODULES
-
-      # udev event notifications don't work reliably inside containers.
-      # SDL2 already tries to automatically detect flatpak and pressure-vessel
-      # and falls back to inotify-based discovery [1]. We make SDL2 do the
-      # same by telling it explicitly.
-      #
-      # [1] <https://github.com/libsdl-org/SDL/commit/8e2746cfb6e1f1a1da5088241a1440fd2535e321>
-      export SDL_JOYSTICK_DISABLE_UDEV=1
-
-      # This is needed for IME (e.g. iBus, fcitx5) to function correctly on non-CJK locales
-      # https://github.com/ValveSoftware/steam-for-linux/issues/781#issuecomment-2004757379
-      export GTK_IM_MODULE='xim'
-
-      # See https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#graphics-driver
-      export LIBGL_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
-      export __EGL_VENDOR_LIBRARY_DIRS=/run/opengl-driver/share/glvnd/egl_vendor.d:/run/opengl-driver-32/share/glvnd/egl_vendor.d
-      export LIBVA_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
-      export VDPAU_DRIVER_PATH=/run/opengl-driver/lib/vdpau:/run/opengl-driver-32/lib/vdpau
-
-      set -a
-      ${lib.toShellVars extraEnv}
-      set +a
-
-      ${extraProfile}
-    '';
-
-    privateTmp = true;
-
-    inherit extraPreBwrapCmds;
-
-    extraBwrapArgs = [
-      # Steam will dump crash reports here, make those more accessible
-      "--bind-try /tmp/dumps /tmp/dumps"
-    ] ++ extraBwrapArgs;
-  };
-in steamEnv {
-  name = "steam";
-
-  runScript = writeShellScript "steam-wrapped" ''
-    exec steam ${extraArgs} "$@"
-  '';
-
-  passthru.run = steamEnv {
-    name = "steam-run";
-
-    runScript = writeShellScript "steam-run" ''
-      if [ $# -eq 0 ]; then
-        echo "Usage: steam-run command-to-run args..." >&2
-        exit 1
-      fi
-
-      exec "$@"
-    '';
-
-    meta = (steam.meta or {}) // {
-      description = "Run commands in the same FHS environment that is used for Steam";
-      mainProgram = "steam-run";
-      name = "steam-run";
-      # steam-run itself is just a script that lives in nixpkgs (which is licensed under MIT).
-      # steam is a dependency and already unfree, so normal steam-run will not install without
-      # allowing unfree packages or appropriate `allowUnfreePredicate` rules.
-      license = lib.licenses.mit;
-    };
-  };
-
-  meta = (steam.meta or {}) // {
-    description = "Steam dependencies (dummy package, do not use)";
-  };
-}
diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
deleted file mode 100644
index bbdb946a6b06..000000000000
--- a/pkgs/games/steam/steam.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib, stdenv, fetchurl, runtimeShell, traceDeps ? false, bash }:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "steam-original";
-  version = "1.0.0.81";
-
-  src = fetchurl {
-    # use archive url so the tarball doesn't 404 on a new release
-    url = "https://repo.steampowered.com/steam/archive/stable/steam_${finalAttrs.version}.tar.gz";
-    hash = "sha256-Gia5182s4J4E3Ia1EeC5kjJX9mSltsr+b+1eRtEXtPk=";
-  };
-
-  makeFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
-
-  postInstall =
-  let
-   traceLog = "/tmp/steam-trace-dependencies.log";
-  in ''
-    rm $out/bin/steamdeps
-    ${lib.optionalString traceDeps ''
-      cat > $out/bin/steamdeps <<EOF
-      #!${runtimeShell}
-      echo \$1 >> ${traceLog}
-      cat \$1 >> ${traceLog}
-      echo >> ${traceLog}
-      EOF
-      chmod +x $out/bin/steamdeps
-    ''}
-
-    # install udev rules
-    mkdir -p $out/etc/udev/rules.d/
-    cp ./subprojects/steam-devices/*.rules $out/etc/udev/rules.d/
-    substituteInPlace $out/etc/udev/rules.d/60-steam-input.rules \
-      --replace "/bin/sh" "${bash}/bin/bash"
-
-    # this just installs a link, "steam.desktop -> /lib/steam/steam.desktop"
-    rm $out/share/applications/steam.desktop
-    sed -e 's,/usr/bin/steam,steam,g' steam.desktop > $out/share/applications/steam.desktop
-  '';
-
-  passthru.updateScript = ./update-bootstrap.py;
-
-  meta = with lib; {
-    description = "Digital distribution platform";
-    longDescription = ''
-      Steam is a video game digital distribution service and storefront from Valve.
-
-      To install on NixOS, please use the option `programs.steam.enable = true`.
-    '';
-    homepage = "https://store.steampowered.com/";
-    license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ jagajaga ];
-    mainProgram = "steam";
-  };
-})
diff --git a/pkgs/games/steam/steamcmd.nix b/pkgs/games/steam/steamcmd.nix
deleted file mode 100644
index 69d5cd8a7863..000000000000
--- a/pkgs/games/steam/steamcmd.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib, stdenv, fetchurl, steam-run, bash, coreutils
-, steamRoot ? "~/.local/share/Steam"
-}:
-
-stdenv.mkDerivation {
-  pname = "steamcmd";
-  version = "20180104"; # According to steamcmd_linux.tar.gz mtime
-
-  src = fetchurl {
-    url = "https://web.archive.org/web/20240521141411/https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz";
-    hash = "sha256-zr8ARr/QjPRdprwJSuR6o56/QVXl7eQTc7V5uPEHHnw=";
-  };
-
-  # The source tarball does not have a single top-level directory.
-  preUnpack = ''
-    mkdir $name
-    cd $name
-    sourceRoot=.
-  '';
-
-  buildInputs = [ bash steam-run ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out/share/steamcmd/linux32
-    install -Dm755 steamcmd.sh $out/share/steamcmd/steamcmd.sh
-    install -Dm755 linux32/* $out/share/steamcmd/linux32
-
-    mkdir -p $out/bin
-    substitute ${./steamcmd.sh} $out/bin/steamcmd \
-      --subst-var out \
-      --subst-var-by coreutils ${coreutils} \
-      --subst-var-by steamRoot "${steamRoot}" \
-      --subst-var-by steamRun ${steam-run}
-    chmod 0755 $out/bin/steamcmd
-  '';
-
-  meta = with lib; {
-    homepage = "https://developer.valvesoftware.com/wiki/SteamCMD";
-    description = "Steam command-line tools";
-    mainProgram = "steamcmd";
-    platforms = platforms.linux;
-    license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ tadfisher ];
-  };
-}
diff --git a/pkgs/games/steam/steamcmd.sh b/pkgs/games/steam/steamcmd.sh
deleted file mode 100644
index 588badb41a1a..000000000000
--- a/pkgs/games/steam/steamcmd.sh
+++ /dev/null
@@ -1,27 +0,0 @@
-#!@bash@/bin/bash -e
-
-# Always run steamcmd in the user's Steam root.
-STEAMROOT=@steamRoot@
-
-# Add coreutils to PATH for mkdir, ln and cp used below
-PATH=$PATH${PATH:+:}@coreutils@/bin
-
-# Create a facsimile Steam root if it doesn't exist.
-if [ ! -e "$STEAMROOT" ]; then
-  mkdir -p "$STEAMROOT"/{appcache,config,logs,Steamapps/common}
-  mkdir -p ~/.steam
-  ln -sf "$STEAMROOT" ~/.steam/root
-  ln -sf "$STEAMROOT" ~/.steam/steam
-fi
-
-# Copy the system steamcmd install to the Steam root. If we don't do
-# this, steamcmd assumes the path to `steamcmd` is the Steam root.
-# Note that symlinks don't work here.
-if [ ! -e "$STEAMROOT/steamcmd.sh" ]; then
-  mkdir -p "$STEAMROOT/linux32"
-  # steamcmd.sh will replace these on first use
-  cp @out@/share/steamcmd/steamcmd.sh "$STEAMROOT/."
-  cp @out@/share/steamcmd/linux32/* "$STEAMROOT/linux32/."
-fi
-
-@steamRun@/bin/steam-run "$STEAMROOT/steamcmd.sh" "$@"
diff --git a/pkgs/games/steam/update-bootstrap.py b/pkgs/games/steam/update-bootstrap.py
deleted file mode 100755
index 7720a08f4fce..000000000000
--- a/pkgs/games/steam/update-bootstrap.py
+++ /dev/null
@@ -1,31 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell --pure --keep NIX_PATH -i python3 -p git nix-update "python3.withPackages (ps: [ ps.beautifulsoup4 ps.requests ])"
-
-import sys
-import re
-import requests
-import subprocess
-from bs4 import BeautifulSoup
-
-VERSION_PATTERN = re.compile(r'^steam_(?P<ver>(\d+\.)+)tar.gz$')
-
-found_versions = []
-response = requests.get("https://repo.steampowered.com/steam/archive/stable/")
-soup = BeautifulSoup (response.text, "html.parser")
-for a in soup.find_all("a"):
-    href = a["href"]
-    if not href.endswith(".tar.gz"):
-        continue
-
-    match = VERSION_PATTERN.match(href)
-    if match is not None:
-        version = match.groupdict()["ver"][0:-1]
-        found_versions.append(version)
-
-if len(found_versions) == 0:
-    print("Failed to find available versions!", file=sys.stderr)
-    sys.exit(1)
-
-found_versions.sort()
-subprocess.run(["nix-update", "--version", found_versions[-1], "steamPackages.steam"])
-found_versions[0]
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index beb2e4615302..16bc4f059475 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1550,6 +1550,13 @@ mapAliases {
   ssm-agent = amazon-ssm-agent; # Added 2023-10-17
   starboard-octant-plugin = throw "starboard-octant-plugin has been dropped due to needing octant which is archived"; # Added 2023-09-29
   starspace = throw "starspace has been removed from nixpkgs, as it was broken"; # Added 2024-07-15
+  steamPackages = {
+    steamArch = throw "`steamPackages.steamArch` has been removed as it's no longer applicable";
+    steam = lib.warn "`steamPackages.steam` has been moved to top level as `steam-unwrapped`" steam-unwrapped;
+    steam-fhsenv = lib.warn "`steamPackages.steam-fhsenv` has been moved to top level as `steam`" steam;
+    steam-fhsenv-without-steam = lib.warn "`steamPackages.steam-fhsenv-without-steam` has been moved to top level as `steam-fhsenv-without-steam`" steam-fhsenv-without-steam;
+    steamcmd = lib.warn "`steamPackages.steamcmd` has been moved to top level as `steamcmd`" steamcmd;
+  };
   steam-small = steam; # Added 2024-09-12
   steam-run-native = steam-run; # added 2022-02-21
   StormLib = stormlib; # Added 2024-01-21
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89501790ab91..da091b43dd45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35203,17 +35203,14 @@ with pkgs;
 
   stockfish = callPackage ../games/stockfish { };
 
-  steamPackages = recurseIntoAttrs (callPackage ../games/steam { });
-
-  steam = steamPackages.steam-fhsenv;
-
   steam-run = steam.run;
 
-  steam-run-free = steamPackages.steam-fhsenv-without-steam.run;
+  # This exists so Hydra tries to build all of Steam's dependencies.
+  steam-fhsenv-without-steam = steam.override { steam-unwrapped = null; };
 
-  steam-tui = callPackage ../games/steam-tui { };
+  steam-run-free = steam-fhsenv-without-steam.run;
 
-  steamcmd = steamPackages.steamcmd;
+  steam-tui = callPackage ../games/steam-tui { };
 
   steam-acf = callPackage ../tools/games/steam-acf { };
 
diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index bd88c98df960..51c2b44fc584 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -21,7 +21,6 @@
       rPackages
       roundcubePlugins
       sourceHanPackages
-      steamPackages
       ut2004Packages
       zabbix50
       zabbix60
