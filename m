From: "Jacob Birkett" <jacob@birkett.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tidal-hifi: reorder desktop entry keys according to spec
Date: Tue, 24 Jun 2025 07:23:55 +0000
Message-ID: <419474.patch.5df798588863@nixpkgs.nixlore.dev>
In-Reply-To: <419474@nixpkgs.nixlore.dev>
References: <419474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419474/commits/5df798588863eee145747224771c69010cdeae3e
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reorders all of the attributes to follow the same order as the
Freedesktop.org specification.

<https://specifications.freedesktop.org/desktop-entry-spec/1.4/recognized-keys.html>
---
 pkgs/by-name/ti/tidal-hifi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index c7314ecfa706..d71e1ab39cf4 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -125,15 +125,15 @@ buildNpmPackage {
 
   desktopItems = [
     (makeDesktopItem {
-      exec = "tidal-hifi";
+      type = "Application";
       name = "TIDAL Hi-Fi";
       desktopName = "tidal-hifi";
       genericName = "TIDAL Hi-Fi";
       comment = "The web version of listen.tidal.com running in electron with hifi support thanks to widevine.";
       icon = "tidal-hifi";
-      startupNotify = true;
+      exec = "tidal-hifi";
       terminal = false;
-      type = "Application";
+      mimeTypes = [ "x-scheme-handler/tidal" ];
       categories = [
         "Network"
         "Application"
@@ -141,8 +141,8 @@ buildNpmPackage {
         "Audio"
         "Video"
       ];
+      startupNotify = true;
       startupWMClass = "tidal-hifi";
-      mimeTypes = [ "x-scheme-handler/tidal" ];
       extraConfig.X-PulseAudio-Properties = "media.role=music";
     })
   ];
