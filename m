From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] station: drop
Date: Sat, 21 Jun 2025 21:06:39 +0000
Message-ID: <418841.patch.75e66a1ad294@nixpkgs.nixlore.dev>
In-Reply-To: <418841@nixpkgs.nixlore.dev>
References: <418841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418841/commits/75e66a1ad294816f71f19578a291ed91a0c14c09
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the contributing guidelines there must be a committer in
meta.maintainers to unblock fast updates.

But this browser is a joke, all electron browser are. They cannot be safe
browsers by design. And this one pins Electron 27 and we ship its
vendored Electron version. It went EOL on 2024-04-16.

(cherry picked from commit b96ba61ce130cdd621d8468c8e11cd021d63fb96)
---
 pkgs/by-name/st/station/package.nix | 43 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/st/station/package.nix

diff --git a/pkgs/by-name/st/station/package.nix b/pkgs/by-name/st/station/package.nix
deleted file mode 100644
index 7e9391b6866f..000000000000
--- a/pkgs/by-name/st/station/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  appimageTools,
-  fetchurl,
-  lib,
-}:
-
-let
-  pname = "station";
-  version = "1.52.2";
-
-  src = fetchurl {
-    url = "https://github.com/getstation/desktop-app-releases/releases/download/${version}/Station-${version}-x86_64.AppImage";
-    sha256 = "0lhiwvnf94is9klvzrqv2wri53gj8nms9lg2678bs4y58pvjxwid";
-  };
-
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
-
-  profile = ''
-    export LC_ALL=C.UTF-8
-  '';
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/browserx.desktop $out/share/applications/browserx.desktop
-    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/browserx.png \
-      $out/share/icons/hicolor/512x512/apps/browserx.png
-    substituteInPlace $out/share/applications/browserx.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-  '';
-
-  meta = with lib; {
-    description = "Single place for all of your web applications";
-    homepage = "https://getstation.com";
-    license = licenses.mit;
-    platforms = [ "x86_64-linux" ];
-    maintainers = [ ];
-    mainProgram = "station";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f855c5ba5134..a552518974cf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1784,6 +1784,7 @@ mapAliases {
   ssm-agent = amazon-ssm-agent; # Added 2023-10-17
   starpls-bin = starpls;
   starspace = throw "starspace has been removed from nixpkgs, as it was broken"; # Added 2024-07-15
+  station = throw "station has been removed from nixpkgs, as there were no committers among its maintainers to unblock security issues"; # added 2025-06-16
   steamPackages = {
     steamArch = throw "`steamPackages.steamArch` has been removed as it's no longer applicable";
     steam = lib.warnOnInstantiate "`steamPackages.steam` has been moved to top level as `steam-unwrapped`" steam-unwrapped;
