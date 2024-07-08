From: "Tyler Langlois" <tjl@byu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/geoclue2: issue warnings when mozilla location service is set
Date: Mon, 08 Jul 2024 05:53:45 +0000
Message-ID: <325430.patch.af420ed14944@nixpkgs.nixlore.dev>
In-Reply-To: <325430@nixpkgs.nixlore.dev>
References: <325430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325430/commits/af420ed149448817327d4a7a68fbbf730c396ba4
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provider is now-defunct and will not work correctly.
For additional information, refer to: https://github.com/NixOS/nixpkgs/issues/321121
---
 nixos/modules/services/desktops/geoclue2.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index 72a26933b222..21dc385b5e2b 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -12,6 +12,8 @@ let
 
   defaultWhitelist = [ "gnome-shell" "io.elementary.desktop.agent-geoclue2" ];
 
+  mozillaLocationServices = "https://location.services.mozilla.com/v1/geolocate?key=geoclue";
+
   appConfigModule = types.submodule ({ name, ... }: {
     options = {
       desktopID = mkOption {
@@ -125,7 +127,7 @@ in
 
       geoProviderUrl = mkOption {
         type = types.str;
-        default = "https://location.services.mozilla.com/v1/geolocate?key=geoclue";
+        default = mozillaLocationServices;
         example = "https://www.googleapis.com/geolocation/v1/geolocate?key=YOUR_KEY";
         description = ''
           The url to the wifi GeoLocation Service.
@@ -179,6 +181,12 @@ in
 
   ###### implementation
   config = mkIf cfg.enable {
+    warnings = optional (cfg.geoProviderUrl == mozillaLocationServices)
+      ''
+        The location server at ${cfg.geoProviderUrl} has been retired and is no longer functional.
+        Any services reliant on geoclue2 for location services will likely fail to operate correctly.
+        Consider setting an alternative provider URL to continue using geoclue2.
+      '';
 
     environment.systemPackages = [ package ];
 
