From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/xserver: deprecate services.xserver.videoDriver
Date: Wed, 10 Apr 2024 23:39:32 +0000
Message-ID: <303243.patch.705e1a204a4e@nixpkgs.nixlore.dev>
In-Reply-To: <303243@nixpkgs.nixlore.dev>
References: <303243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303243/commits/705e1a204a4e7fc7aa7fe5c80cda223c130f3877
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 88bc0c6ddf54..6af66de40f50 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -164,6 +164,8 @@ in
     [ ./display-managers/default.nix
       ./window-managers/default.nix
       ./desktop-managers/default.nix
+      (lib.mkRemovedOptionModule [ "services" "xserver" "videoDriver" ]
+        "videoDriver has been removed, use services.xserver.videoDrivers instead.")
       (lib.mkRemovedOptionModule [ "services" "xserver" "useGlamor" ]
         "Option services.xserver.useGlamor was removed because it is unnecessary. Drivers that uses Glamor will use it automatically.")
       (lib.mkRenamedOptionModuleWith {
@@ -316,17 +318,6 @@ in
         '';
       };
 
-      videoDriver = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        example = "i810";
-        description = ''
-          The name of the video driver for your graphics card.  This
-          option is obsolete; please set the
-          {option}`services.xserver.videoDrivers` instead.
-        '';
-      };
-
       drivers = mkOption {
         type = types.listOf types.attrs;
         internal = true;
@@ -644,8 +635,6 @@ in
                     || config.services.greetd.enable);
       in mkIf (default) (mkDefault true);
 
-    services.xserver.videoDrivers = mkIf (cfg.videoDriver != null) [ cfg.videoDriver ];
-
     # FIXME: somehow check for unknown driver names.
     services.xserver.drivers = flip concatMap cfg.videoDrivers (name:
       let driver =
