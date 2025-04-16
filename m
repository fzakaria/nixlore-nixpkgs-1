From: "Gabe Venberg" <gabevenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/homepage-dashboard: Set ALLOWED_HOSTS env var.
Date: Wed, 16 Apr 2025 12:03:17 +0000
Message-ID: <399179.patch.65f92138c1dc@nixpkgs.nixlore.dev>
In-Reply-To: <399179@nixpkgs.nixlore.dev>
References: <399179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399179/commits/65f92138c1dc2b0f23f2e9ab7d6b635027054eff
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

homepage 1.0.0 requires this var to be set, this change allows setting
it without building an environmentFile.
---
 .../modules/services/misc/homepage-dashboard.nix  | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
index 72861fdbbe87..1a541963187b 100644
--- a/nixos/modules/services/misc/homepage-dashboard.nix
+++ b/nixos/modules/services/misc/homepage-dashboard.nix
@@ -4,7 +4,6 @@
   lib,
   ...
 }:
-
 let
   cfg = config.services.homepage-dashboard;
   # Define the settings format used for this program
@@ -29,6 +28,19 @@ in
         description = "Port for Homepage to bind to.";
       };
 
+      allowedHosts = lib.mkOption {
+        type = lib.types.str;
+        default = "localhost:8082,127.0.0.1:8082";
+        example = "example.com";
+        description = ''
+          Hosts that homepage-dashboard will be running under.
+          You will want to change this in order to acess homepage from anything other than localhost.
+          see the upsream documentation:
+
+          <https://gethomepage.dev/installation/#homepage_allowed_hosts>
+        '';
+      };
+
       environmentFile = lib.mkOption {
         type = lib.types.str;
         description = ''
@@ -215,6 +227,7 @@ in
         NIXPKGS_HOMEPAGE_CACHE_DIR = "/var/cache/homepage-dashboard";
         PORT = toString cfg.listenPort;
         LOG_TARGETS = "stdout";
+        HOMEPAGE_ALLOWED_HOSTS = cfg.allowedHosts;
       };
 
       serviceConfig = {
