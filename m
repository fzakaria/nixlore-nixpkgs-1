From: "matt1432" <matt@nelim.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/spotifyd: add package option
Date: Thu, 19 Sep 2024 00:18:24 +0000
Message-ID: <342913.patch.3cab7909b34b@nixpkgs.nixlore.dev>
In-Reply-To: <342913@nixpkgs.nixlore.dev>
References: <342913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342913/commits/3cab7909b34bce271f4345d6c7af267ebf8da0c2
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/spotifyd.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index 9d2160f1c6d3..7f4e9356f28d 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -6,11 +6,13 @@
 }:
 let
   inherit (lib)
+    getExe
     id
     maintainers
     mkEnableOption
     mkIf
     mkOption
+    mkPackageOption
     types
     ;
 
@@ -34,6 +36,10 @@ in
     services.spotifyd = {
       enable = mkEnableOption "spotifyd, a Spotify playing daemon";
 
+      package = mkPackageOption pkgs "spotifyd" {
+        example = "pkgs.spotifyd.override { withMpris = false; }";
+      };
+
       config = mkOption {
         default = "";
         type = types.lines;
@@ -75,7 +81,7 @@ in
       description = "spotifyd, a Spotify playing daemon";
       environment.SHELL = "/bin/sh";
       serviceConfig = {
-        ExecStart = "${pkgs.spotifyd}/bin/spotifyd --no-daemon --cache-path /var/cache/spotifyd --config-path ${spotifydConf}";
+        ExecStart = "${getExe cfg.package} --no-daemon --cache-path /var/cache/spotifyd --config-path ${spotifydConf}";
         Restart = "always";
         RestartSec = 12;
         DynamicUser = true;
