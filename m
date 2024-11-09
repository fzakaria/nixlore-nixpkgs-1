From: "Femi Agbabiaka" <femi@femiagbabiaka.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feat: refactor plexamp package, add support for darwin aarch64 and amd64
Date: Sat, 09 Nov 2024 01:49:08 +0000
Message-ID: <354657.patch.15972ba66c99@nixpkgs.nixlore.dev>
In-Reply-To: <354657@nixpkgs.nixlore.dev>
References: <354657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354657/commits/15972ba66c99c019941d817355b1eca658af4523
X-GitHub-Login: femiagbabiaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, add femiagbabiaka to maintainers list
---
 maintainers/maintainer-list.nix             |  6 ++++
 pkgs/applications/audio/plexamp/darwin.nix  | 33 +++++++++++++++++++
 pkgs/applications/audio/plexamp/default.nix | 36 ++++-----------------
 pkgs/applications/audio/plexamp/linux.nix   | 28 ++++++++++++++++
 4 files changed, 74 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/applications/audio/plexamp/darwin.nix
 create mode 100644 pkgs/applications/audio/plexamp/linux.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 90ac8b9459f1..096603d97ad3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7108,6 +7108,12 @@
       { fingerprint = "7E08 6842 0934 AA1D 6821  1F2A 671E 39E6 744C 807D"; }
     ];
   };
+  femiagbabiaka = {
+    email = "femi@femiagbabiaka.xyz";
+    github = "femiagbabiaka";
+    githubId = 5712318;
+    name = "Femi Agbabiaka";
+  };
   fernsehmuell = {
     email = "fernsehmuel@googlemail.com";
     matrix = "@fernsehmuell:matrix.org";
diff --git a/pkgs/applications/audio/plexamp/darwin.nix b/pkgs/applications/audio/plexamp/darwin.nix
new file mode 100644
index 000000000000..f3d9447408d0
--- /dev/null
+++ b/pkgs/applications/audio/plexamp/darwin.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchurl, pname, meta, version, undmg }:
+
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = if stdenv.hostPlatform.isAarch64 then (
+    fetchurl {
+      url = "https://web.archive.org/web/20241108231325/https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}-arm64.dmg";
+      hash = "sha256-sXVJaL6E0VK0dNm6BBUqApD1HYwlWg+rQTkltMEK0zI=";
+    }) 
+  else (
+    fetchurl {
+      url = "https://web.archive.org/web/20241108231802/https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}-x64.dmg";
+      hash = "sha256-3O8xcy2hklOHKiFWzuanlq4MeCyS7DKHJysdqLoSl9Q=";
+    });
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  meta = meta // {
+    maintainers = with lib.maintainers; [femiagbabiaka];
+  };
+}
diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
index 5b83e9968af8..5bd3cc51f9e8 100644
--- a/pkgs/applications/audio/plexamp/default.nix
+++ b/pkgs/applications/audio/plexamp/default.nix
@@ -1,34 +1,9 @@
-{ lib, fetchurl, appimageTools, makeWrapper }:
+{ lib, stdenv, fetchurl, appimageTools, makeWrapper, callPackage, ... }@args:
 
 let
   pname = "plexamp";
   version = "4.11.2";
-
-  src = fetchurl {
-    url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
-    name = "${pname}-${version}.AppImage";
-    hash = "sha512-cNBupLFHhq7GDoj/QYGsS0UShTKmDpf/JxBZS92VwTCuuBjScTMGF0cETGEYYnvxqv4vf9MSKNY0/HW9CuguaA==";
-  };
-
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
-    install -m 444 -D ${appimageContents}/plexamp.svg \
-      $out/share/icons/hicolor/scalable/apps/plexamp.svg
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-    source "${makeWrapper}/nix-support/setup-hook"
-    wrapProgram "$out/bin/plexamp" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
-  '';
-
-  passthru.updateScript = ./update-plexamp.sh;
+  extraArgs = removeAttrs args ["callPackage"];
 
   meta = with lib; {
     description = "Beautiful Plex music player for audiophiles, curators, and hipsters";
@@ -36,6 +11,9 @@ appimageTools.wrapType2 {
     changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/76";
     license = licenses.unfree;
     maintainers = with maintainers; [ killercup redhawk synthetica ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin"];
   };
-}
+
+in if stdenv.hostPlatform.isDarwin
+then callPackage ./darwin.nix (removeAttrs extraArgs ["appimageTools" "makeWrapper"] // { inherit pname version meta; })
+else callPackage ./linux.nix (removeAttrs extraArgs ["lib" "stdenv"] // { inherit pname version meta; })
diff --git a/pkgs/applications/audio/plexamp/linux.nix b/pkgs/applications/audio/plexamp/linux.nix
new file mode 100644
index 000000000000..221817dac094
--- /dev/null
+++ b/pkgs/applications/audio/plexamp/linux.nix
@@ -0,0 +1,28 @@
+{ fetchurl, appimageTools, makeWrapper, pname, version, meta }:
+let
+  src = fetchurl {
+    url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
+    name = "${pname}-${version}.AppImage";
+    hash = "sha512-cNBupLFHhq7GDoj/QYGsS0UShTKmDpf/JxBZS92VwTCuuBjScTMGF0cETGEYYnvxqv4vf9MSKNY0/HW9CuguaA==";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src meta;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
+    install -m 444 -D ${appimageContents}/plexamp.svg \
+      $out/share/icons/hicolor/scalable/apps/plexamp.svg
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+    source "${makeWrapper}/nix-support/setup-hook"
+    wrapProgram "$out/bin/plexamp" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+  '';
+
+  passthru.updateScript = ./update-plexamp.sh;
+}
