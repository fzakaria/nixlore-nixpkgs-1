From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] station: drop
Date: Mon, 16 Jun 2025 00:21:10 +0000
Message-ID: <417103.patch.b96ba61ce130@nixpkgs.nixlore.dev>
In-Reply-To: <417103@nixpkgs.nixlore.dev>
References: <417103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417103/commits/b96ba61ce130cdd621d8468c8e11cd021d63fb96
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the contributing guidelines there must be a committer in
meta.maintainers to unblock fast updates.

But this browser is a joke, all electron browser are. They cannot be safe
browsers by design. And this one pins Electron 27 and we ship its
vendored Electron version. It went EOL on 2024-04-16.
---
 pkgs/by-name/st/station/package.nix | 50 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/st/station/package.nix

diff --git a/pkgs/by-name/st/station/package.nix b/pkgs/by-name/st/station/package.nix
deleted file mode 100644
index c80a0ad5a3b4..000000000000
--- a/pkgs/by-name/st/station/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  appimageTools,
-  fetchurl,
-  makeWrapper,
-  nix-update-script,
-}:
-let
-  version = "3.3.0";
-  pname = "station";
-  src = fetchurl {
-    url = "https://github.com/getstation/desktop-app/releases/download/v${version}/Station-x86_64.AppImage";
-    hash = "sha256-OiUVRKpU2W1dJ6z9Dqvxd+W4/oNpG+Zolj43ZHpKaO0=";
-  };
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-  extraInstallCommands = ''
-    source "${makeWrapper}/nix-support/setup-hook"
-    wrapProgram $out/bin/${pname} \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
-    install -m 444 -D ${appimageContents}/station-desktop-app.desktop \
-      $out/share/applications/station-desktop-app.desktop
-    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/station-desktop-app.png \
-      $out/share/icons/hicolor/512x512/apps/station-desktop-app.png
-    substituteInPlace $out/share/applications/station-desktop-app.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=station'
-  '';
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [ "--url=https://github.com/getstation/desktop-app" ];
-    };
-  };
-
-  meta = {
-    changelog = "https://github.com/getstation/desktop-app/releases/tag/v${version}";
-    description = "A single place for all of your web applications";
-    downloadPage = "https://github.com/getstation/desktop-app/releases";
-    homepage = "https://getstation.com/";
-    license = lib.licenses.asl20;
-    mainProgram = "station";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5ef666197848..a4e9de4208c8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1834,6 +1834,7 @@ mapAliases {
   ssm-agent = amazon-ssm-agent; # Added 2023-10-17
   starpls-bin = starpls;
   starspace = throw "starspace has been removed from nixpkgs, as it was broken"; # Added 2024-07-15
+  station = throw "station has been removed from nixpkgs, as there were no committers among its maintainers to unblock security issues"; # added 2025-06-16
   steamPackages = {
     steamArch = throw "`steamPackages.steamArch` has been removed as it's no longer applicable";
     steam = lib.warnOnInstantiate "`steamPackages.steam` has been moved to top level as `steam-unwrapped`" steam-unwrapped;
