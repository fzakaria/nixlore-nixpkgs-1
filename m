From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devdocs-desktop: drop
Date: Wed, 11 Jun 2025 01:02:03 +0000
Message-ID: <415730.patch.4316fc5113ac@nixpkgs.nixlore.dev>
In-Reply-To: <415730@nixpkgs.nixlore.dev>
References: <415730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415730/commits/4316fc5113ace4fb56bacc39758a462f40bf89c6
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream repo archived in Jan 2022. Electron 12 was EOL in Nov 2021.
---
 pkgs/by-name/de/devdocs-desktop/package.nix | 43 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/de/devdocs-desktop/package.nix

diff --git a/pkgs/by-name/de/devdocs-desktop/package.nix b/pkgs/by-name/de/devdocs-desktop/package.nix
deleted file mode 100644
index a0fb3d6cfffb..000000000000
--- a/pkgs/by-name/de/devdocs-desktop/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  appimageTools,
-  fetchurl,
-}:
-
-let
-  version = "0.7.2";
-  pname = "devdocs-desktop";
-
-  src = fetchurl {
-    url = "https://github.com/egoist/devdocs-desktop/releases/download/v${version}/DevDocs-${version}.AppImage";
-    sha256 = "sha256-4ugpzh0Dweae6tKb6uqRhEW9HT+iVIo8MQRbVKTdRFw=";
-  };
-
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
-
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/devdocs.desktop $out/share/applications/devdocs.desktop
-    install -m 444 -D ${appimageContents}/devdocs.png $out/share/icons/hicolor/0x0/apps/devdocs.png
-    substituteInPlace $out/share/applications/devdocs.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-  '';
-
-  meta = with lib; {
-    description = "Full-featured desktop app for DevDocs.io";
-    longDescription = ''
-      DevDocs.io combines multiple API documentations in a fast, organized, and searchable interface. This is an unofficial desktop app for it.
-    '';
-    homepage = "https://github.com/egoist/devdocs-desktop";
-    downloadPage = "https://github.com/egoist/devdocs-desktop/releases";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ymarkus ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "devdocs-desktop";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 81a23b6edbdc..2ce5262e4946 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -532,6 +532,7 @@ mapAliases {
 
   demjson = with python3Packages; toPythonApplication demjson; # Added 2022-01-18
   devdash = throw "'devdash' has been removed as the upstream project was archived"; # Added 2025-03-27
+  devdocs-desktop = throw "'devdocs-desktop' has been removed as it is unmaintained upstream and vendors insecure dependencies"; # Added 2025-06-11
   dfilemanager = throw "'dfilemanager' has been dropped as it was unmaintained"; # Added 2025-06-03
   dgsh = throw "'dgsh' has been removed, as it was broken and unmaintained"; # added 2024-05-09
   dibbler = throw "dibbler was removed because it is not maintained anymore"; # Added 2024-05-14
