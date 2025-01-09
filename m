From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] motivewave: init v6.9.10
Date: Thu, 09 Jan 2025 16:35:02 +0000
Message-ID: <372425.patch.670e62436705@nixpkgs.nixlore.dev>
In-Reply-To: <372425@nixpkgs.nixlore.dev>
References: <372425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372425/commits/670e624367055af86564823584b6e62cfca4b500
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #372396 this generous request
---
 pkgs/applications/misc/motivewave/default.nix | 117 ++++++++++++++++++
 1 file changed, 117 insertions(+)
 create mode 100644 pkgs/applications/misc/motivewave/default.nix

diff --git a/pkgs/applications/misc/motivewave/default.nix b/pkgs/applications/misc/motivewave/default.nix
new file mode 100644
index 000000000000..56be38d4ff61
--- /dev/null
+++ b/pkgs/applications/misc/motivewave/default.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  stdenv,
+  dpkg,
+  makeWrapper,
+  autoPatchelfHook,
+  jdk11,
+  gtk3,
+  glib,
+  xorg,
+  alsa-lib,
+  makeDesktopItem,
+  requireFile,
+  ffmpeg-full,
+  libGL,
+}:
+let
+  version = "6.9.10";
+
+  desktopItem = makeDesktopItem {
+    name = "motivewave";
+    exec = "motivewave";
+    icon = "motivewave";
+    desktopName = "MotiveWave";
+    genericName = "Trading Platform";
+    categories = [
+      "Office"
+      "Finance"
+    ];
+  };
+
+  runtimeLibs = [
+    jdk11
+    gtk3
+    glib
+    xorg.libXtst
+    xorg.libXi
+    xorg.libXxf86vm
+    xorg.libX11
+    xorg.libXext
+    xorg.libXrender
+    xorg.libXrandr
+    alsa-lib
+    ffmpeg-full
+    libGL
+  ];
+in
+stdenv.mkDerivation {
+  pname = "motivewave";
+  inherit version;
+
+  src = requireFile {
+    name = "motivewave_6.9.10_amd64.deb";
+    url = "https://www.motivewave.com/update/download.do?file_type=LINUX";
+    message = ''
+      Please download MotiveWave ${version} for Linux from:
+      https://www.motivewave.com/update/download.do?file_type=LINUX
+
+      After downloading, add it to the Nix store with:
+      nix-store --add-fixed sha256 motivewave_6.9.10_amd64.deb
+    '';
+    sha256 = "17zicacd4jkzlrykjx3n60sz5vf525g33s1l33scl0707493i1yp";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    autoPatchelfHook
+  ];
+
+  buildInputs = runtimeLibs;
+
+  unpackPhase = ''
+    dpkg-deb -x $src .
+  '';
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  autoPatchelfIgnoreMissingDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
+
+    cp -r usr/share/* $out/share/
+
+    mkdir -p $out/bin
+
+    cp usr/share/motivewave/jre/bin/motivewave $out/bin/
+    chmod +x $out/bin/motivewave
+
+    makeWrapper $out/bin/motivewave $out/bin/.motivewave-wrapped \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibs} \
+      --prefix LD_LIBRARY_PATH : $out/share/motivewave/javafx \
+      --prefix PATH : ${lib.makeBinPath [ jdk11 ]} \
+      --set JAVA_HOME ${jdk11} \
+      --set MOTIVEWAVE_HOME $out/share/motivewave
+
+    mv $out/bin/.motivewave-wrapped $out/bin/motivewave
+
+    mkdir -p $out/share/applications
+    cp ${desktopItem}/share/applications/* $out/share/applications/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Advanced trading and technical analysis platform";
+    homepage = "https://www.motivewave.com";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.qxrein ];
+    mainProgram = "motivewave";
+  };
+}
