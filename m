From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/shairport-sync: use conf file instead of arguments
Date: Mon, 09 Dec 2024 21:52:28 +0000
Message-ID: <363739.patch.c38c90191599@nixpkgs.nixlore.dev>
In-Reply-To: <363739@nixpkgs.nixlore.dev>
References: <363739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363739/commits/c38c9019159994a45357504c0683c1d00f4fa06e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/shairport-sync.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
index fe90fc68ba1d..e7bdbefd9897 100644
--- a/nixos/modules/services/networking/shairport-sync.nix
+++ b/nixos/modules/services/networking/shairport-sync.nix
@@ -32,7 +32,10 @@ in
 
       settings =  mkOption {
         type = configFormat.type;
-        default = {};
+        default = {
+          general.output_backend = "pa";
+          diagnostics.log_verbosity = 1;
+        };
         example = {
           general = {
             name = "NixOS Shairport";
@@ -64,7 +67,7 @@ in
 
       arguments = mkOption {
         type = types.str;
-        default = "-v -o pa";
+        default = "";
         description = ''
           Arguments to pass to the daemon. Defaults to a local pulseaudio
           server.
@@ -110,6 +113,11 @@ in
     services.avahi.publish.enable = true;
     services.avahi.publish.userServices = true;
 
+    services.shairport-sync.settings = {
+      general.output_backend = lib.mkDefault "pa";
+      diagnostics.log_verbosity = lib.mkDefault 1;
+    };
+
     users = {
       users.${cfg.user} = {
         description = "Shairport user";
