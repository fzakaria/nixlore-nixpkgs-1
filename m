From: "matt1432" <matt@nelim.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/spotifyd: only create cache dir if unspecified in settings
Date: Thu, 19 Sep 2024 00:18:25 +0000
Message-ID: <342913.patch.2dfe382d4dc3@nixpkgs.nixlore.dev>
In-Reply-To: <342913@nixpkgs.nixlore.dev>
References: <342913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342913/commits/2dfe382d4dc375a1a60a39e060b9aeb419984927
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/spotifyd.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index 7f4e9356f28d..ade39826f87e 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -7,6 +7,7 @@
 let
   inherit (lib)
     getExe
+    hasAttr
     id
     maintainers
     mkEnableOption
@@ -26,10 +27,12 @@ let
       id;
 
   spotifydConf =
-    if cfg.settings != { } then
-      toml.generate "spotify.conf" cfg.settings
-    else
-      warnConfig (pkgs.writeText "spotifyd.conf" cfg.config);
+    if cfg.settings != { } then cfg.settings else warnConfig (builtins.fromTOML cfg.config);
+
+  spotifydConfFile = toml.generate "spotify.conf" spotifydConf;
+
+  defaultCachePath = "/var/cache/spotifyd";
+  cachePath = (spotifydConf.spotifyd or spotifydConf.global).cache_path or defaultCachePath;
 in
 {
   options = {
@@ -69,6 +72,10 @@ in
         assertion = cfg.config == "" || cfg.settings == { };
         message = "At most one of the .config attribute and the .settings attribute may be set";
       }
+      {
+        assertion = hasAttr "spotifyd" spotifydConf || hasAttr "global" spotifydConf;
+        message = "A main spotifyd or global attribute must be set.";
+      }
     ];
 
     systemd.services.spotifyd = {
@@ -81,11 +88,11 @@ in
       description = "spotifyd, a Spotify playing daemon";
       environment.SHELL = "/bin/sh";
       serviceConfig = {
-        ExecStart = "${getExe cfg.package} --no-daemon --cache-path /var/cache/spotifyd --config-path ${spotifydConf}";
+        ExecStart = "${getExe cfg.package} --no-daemon --cache-path ${cachePath} --config-path ${spotifydConfFile}";
         Restart = "always";
         RestartSec = 12;
         DynamicUser = true;
-        CacheDirectory = "spotifyd";
+        CacheDirectory = mkIf (cachePath == defaultCachePath) "spotifyd";
         SupplementaryGroups = [ "audio" ];
       };
     };
