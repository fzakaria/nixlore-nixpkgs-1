From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/octoprint: fix ipv6 host
Date: Sun, 27 Oct 2024 17:59:22 +0000
Message-ID: <351721.patch.a9413c779439@nixpkgs.nixlore.dev>
In-Reply-To: <351721@nixpkgs.nixlore.dev>
References: <351721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351721/commits/a9413c7794392ed19985caab05c58079a3311fcd
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/octoprint.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/octoprint.nix b/nixos/modules/services/misc/octoprint.nix
index 42b2926a7a1e..d8e4c9c302b3 100644
--- a/nixos/modules/services/misc/octoprint.nix
+++ b/nixos/modules/services/misc/octoprint.nix
@@ -5,10 +5,9 @@ let
 
   baseConfig = {
     plugins.curalegacy.cura_engine = "${pkgs.curaengine_stable}/bin/CuraEngine";
-    server.host = cfg.host;
     server.port = cfg.port;
     webcam.ffmpeg = "${pkgs.ffmpeg.bin}/bin/ffmpeg";
-  };
+  } // lib.optionalAttrs (cfg.host != null) {server.host = cfg.host;};
 
   fullConfig = lib.recursiveUpdate cfg.extraConfig baseConfig;
 
@@ -29,8 +28,8 @@ in
       enable = lib.mkEnableOption "OctoPrint, web interface for 3D printers";
 
       host = lib.mkOption {
-        type = lib.types.str;
-        default = "0.0.0.0";
+        type = lib.types.nullOr lib.types.str;
+        default = null;
         description = ''
           Host to bind OctoPrint to.
         '';
