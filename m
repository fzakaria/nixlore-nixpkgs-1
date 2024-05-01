From: "arkannon" <arkannon@arkmac.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parsec-bin: Add darwin support
Date: Wed, 01 May 2024 08:06:01 +0000
Message-ID: <308204.patch.cceeee93ff0b@nixpkgs.nixlore.dev>
In-Reply-To: <308204@nixpkgs.nixlore.dev>
References: <308204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308204/commits/cceeee93ff0b4a1ffb855681e6fbf728c19fd653
X-GitHub-Login: ArkieSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/parsec/bin.nix     | 124 ------------------
 pkgs/applications/misc/parsec/default.nix |  14 ++
 pkgs/applications/misc/parsec/generic.nix | 153 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   2 +-
 4 files changed, 168 insertions(+), 125 deletions(-)
 delete mode 100644 pkgs/applications/misc/parsec/bin.nix
 create mode 100644 pkgs/applications/misc/parsec/default.nix
 create mode 100644 pkgs/applications/misc/parsec/generic.nix

diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
deleted file mode 100644
index e6c250afc321..000000000000
--- a/pkgs/applications/misc/parsec/bin.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-{ stdenvNoCC
-, stdenv
-, lib
-, dpkg
-, autoPatchelfHook
-, makeWrapper
-, fetchurl
-, alsa-lib
-, openssl
-, udev
-, libglvnd
-, libX11
-, libXcursor
-, libXi
-, libXrandr
-, libXfixes
-, libpulseaudio
-, libva
-, ffmpeg_5
-, libpng
-, libjpeg8
-, curl
-, vulkan-loader
-, gnome
-, zenity ? gnome.zenity
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "parsec-bin";
-  version = "150_93b";
-
-  src = fetchurl {
-    url = "https://web.archive.org/web/20240329180120/https://builds.parsec.app/package/parsec-linux.deb";
-    sha256 = "sha256-wfsauQMubnGKGfL9c0Zee5g3nn0eEnOFalQNL3d4weE=";
-  };
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    dpkg-deb -x $src .
-
-    runHook postUnpack
-  '';
-
-  nativeBuildInputs = [ dpkg autoPatchelfHook makeWrapper ];
-
-  buildInputs = [
-    stdenv.cc.cc # libstdc++
-    libglvnd
-    libX11
-  ];
-
-  runtimeDependenciesPath = lib.makeLibraryPath [
-    stdenv.cc.cc
-    libglvnd
-    openssl
-    udev
-    alsa-lib
-    libpulseaudio
-    libva
-    ffmpeg_5
-    libpng
-    libjpeg8
-    curl
-    libX11
-    libXcursor
-    libXi
-    libXrandr
-    libXfixes
-    vulkan-loader
-  ];
-
-  binPath = lib.makeBinPath [
-    zenity
-  ];
-
-  prepareParsec = ''
-    if [[ ! -e "$HOME/.parsec/appdata.json" ]]; then
-      mkdir -p "$HOME/.parsec"
-      cp --no-preserve=mode,ownership,timestamps ${placeholder "out"}/share/parsec/skel/* "$HOME/.parsec/"
-    fi
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    mv usr/* $out
-
-    wrapProgram $out/bin/parsecd \
-      --prefix PATH : "$binPath" \
-      --prefix LD_LIBRARY_PATH : "$runtimeDependenciesPath" \
-      --run "$prepareParsec"
-
-    substituteInPlace $out/share/applications/parsecd.desktop \
-      --replace "/usr/bin/parsecd" "parsecd" \
-      --replace "/usr/share/icons" "${placeholder "out"}/share/icons"
-
-    runHook postInstall
-  '';
-
-  # Only the main binary needs to be patched, the wrapper script handles
-  # everything else. The libraries in `share/parsec/skel` would otherwise
-  # contain dangling references when copied out of the nix store.
-  dontAutoPatchelf = true;
-
-  fixupPhase = ''
-    runHook preFixup
-
-    autoPatchelf $out/bin
-
-    runHook postFixup
-  '';
-
-  meta = with lib; {
-    homepage = "https://parsec.app/";
-    changelog = "https://parsec.app/changelog";
-    description = "Remote streaming service client";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ arcnmx pabloaul ];
-    platforms = platforms.linux;
-    mainProgram = "parsecd";
-  };
-}
diff --git a/pkgs/applications/misc/parsec/default.nix b/pkgs/applications/misc/parsec/default.nix
new file mode 100644
index 000000000000..dd64b156c3f7
--- /dev/null
+++ b/pkgs/applications/misc/parsec/default.nix
@@ -0,0 +1,14 @@
+{ targetPlatform, callPackage }:
+  if targetPlatform.isDarwin
+  then {
+    pname = "parsec-bin";
+    version = "150_93c";
+    url = "https://archive.org/download/20240430150_93C/parsec-macos.pkg";
+    hash = "sha256-xTtg0WW9XKN6VNxZzZWQ8ydzdy2XW5ZuHJs1DO2muLY=";
+  }
+  else {
+    pname = "parsec-bin";
+    version = "150_93b";
+    url = "https://web.archive.org/web/20240329180120/https://builds.parsec.app/package/parsec-linux.deb";
+    hash = "sha256-wfsauQMubnGKGfL9c0Zee5g3nn0eEnOFalQNL3d4weE=";
+  }
diff --git a/pkgs/applications/misc/parsec/generic.nix b/pkgs/applications/misc/parsec/generic.nix
new file mode 100644
index 000000000000..a40377651cd0
--- /dev/null
+++ b/pkgs/applications/misc/parsec/generic.nix
@@ -0,0 +1,153 @@
+{ stdenvNoCC
+, stdenv
+, lib
+, dpkg
+, autoPatchelfHook
+, makeWrapper
+, fetchurl
+, alsa-lib
+, openssl
+, udev
+, libglvnd
+, libX11
+, libXcursor
+, libXi
+, libXrandr
+, libXfixes
+, libpulseaudio
+, libva
+, ffmpeg_5
+, libpng
+, libjpeg8
+, curl
+, vulkan-loader
+, gnome
+, zenity ? gnome.zenity
+, darwin
+, p7zip
+, libarchive
+}:
+
+{ pname
+, version
+, url
+, hash
+}:
+
+stdenvNoCC.mkDerivation rec {
+  inherit pname version;
+
+  src = fetchurl {
+    inherit url hash;
+  };
+
+  unpackPhase = lib.optionalString stdenv.isLinux
+  ''
+    runHook preUnpack
+
+    dpkg-deb -x $src .
+
+    runHook postUnpack
+  ''
+  + lib.optionalString stdenv.isDarwin
+  ''
+    7z x $src
+    bsdtar -xf Payload~
+  '';
+
+  nativeBuildInputs = lib.optionals stdenv.isLinux [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+  ] ++ lib.optionals stdenv.isDarwin [
+    libarchive
+    p7zip
+  ];
+
+  buildInputs = lib.optionals stdenv.isLinux [
+    stdenv.cc.cc # libstdc++
+    libglvnd
+    libX11
+  ];
+
+  runtimeDependenciesPath = lib.optionalString stdenv.isLinux
+  (lib.makeLibraryPath [
+    stdenv.cc.cc
+    libglvnd
+    openssl
+    udev
+    alsa-lib
+    libpulseaudio
+    libva
+    ffmpeg_5
+    libpng
+    libjpeg8
+    curl
+    libX11
+    libXcursor
+    libXi
+    libXrandr
+    libXfixes
+    vulkan-loader
+  ]);
+
+  binPath = lib.makeBinPath [
+    zenity
+  ];
+
+  prepareParsec = ''
+    if [[ ! -e "$HOME/.parsec/appdata.json" ]]; then
+      mkdir -p "$HOME/.parsec"
+      cp --no-preserve=mode,ownership,timestamps ${placeholder "out"}/share/parsec/skel/* "$HOME/.parsec/"
+    fi
+  '';
+
+  installPhase = lib.optionalString stdenv.isLinux ''
+    runHook preInstall
+
+    mkdir $out
+    mv usr/* $out
+
+    wrapProgram $out/bin/parsecd \
+      --prefix PATH : "$binPath" \
+      --prefix LD_LIBRARY_PATH : "$runtimeDependenciesPath" \
+      --run "$prepareParsec"
+
+    substituteInPlace $out/share/applications/parsecd.desktop \
+      --replace "/usr/bin/parsecd" "parsecd" \
+      --replace "/usr/share/icons" "${placeholder "out"}/share/icons"
+
+    runHook postInstall
+  ''
+  + lib.optionalString stdenv.isDarwin
+  ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -R Parsec.app $out/Applications/
+
+    runHook postInstall
+  '';
+  # Only the main binary needs to be patched, the wrapper script handles
+  # everything else. The libraries in `share/parsec/skel` would otherwise
+  # contain dangling references when copied out of the nix store.
+  dontAutoPatchelf = true;
+
+  fixupPhase = lib.optionalString stdenv.isLinux ''
+    runHook preFixup
+
+    autoPatchelf $out/bin
+
+    runHook postFixup
+  '';
+
+  meta = with lib; {
+    homepage = "https://parsec.app/";
+    changelog = "https://parsec.app/changelog";
+    description = "Remote streaming service client";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ arcnmx pabloaul ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    mainProgram = "parsecd";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 628cbadf9136..e584a7eb58fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33780,7 +33780,7 @@ with pkgs;
     enableDbusUi = false;
   };
 
-  parsec-bin = callPackage ../applications/misc/parsec/bin.nix { };
+  parsec-bin = callPackage ../applications/misc/parsec { };
 
   pavucontrol = callPackage ../applications/audio/pavucontrol { };
 
