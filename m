From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Tue, 27 May 2025 17:22:00 +0000
Message-ID: <399266.r2871938039@nixpkgs.nixlore.dev>
In-Reply-To: <399266@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#pullrequestreview-2871938039
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Minor inconsistencies in the modules file.

```patch
diff --git a/nixos/modules/services/misc/overseerr.nix b/nixos/modules/services/misc/overseerr.nix
index 2aff07d43e83..f9a979a23cfc 100644
--- a/nixos/modules/services/misc/overseerr.nix
+++ b/nixos/modules/services/misc/overseerr.nix
@@ -12,16 +12,16 @@ in
   meta.maintainers = [ lib.maintainers.jf-uu ];
 
   options.services.overseerr = {
-    enable = lib.mkEnableOption "Overseerr, a request management and media discovery tool for the Plex ecosystem";
+    enable = lib.mkEnableOption "Overseerr, a request management and media discovery tool for the Plex ecosystem.";
 
     package = lib.mkPackageOption pkgs "overseerr" { };
 
-    openFirewall = lib.mkEnableOption "opening a port in the firewall for the Overseerr web interface";
+    openFirewall = lib.mkEnableOption "Open a port in the firewall for the Overseerr web interface.";
 
     port = lib.mkOption {
       type = lib.types.port;
       default = 5055;
-      description = ''The port which the Overseerr web UI should listen to.'';
+      description = "The port which the Overseerr web UI should listen to.";
     };
 
     dataDir = lib.mkOption {
```
