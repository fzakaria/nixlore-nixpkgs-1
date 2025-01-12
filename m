From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/meme-bingo-web: add address and openFirewall options
Date: Sun, 12 Jan 2025 20:27:20 +0000
Message-ID: <373278.patch.db6c59929b8d@nixpkgs.nixlore.dev>
In-Reply-To: <373278@nixpkgs.nixlore.dev>
References: <373278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373278/commits/db6c59929b8dd89e563316bd699ebc364a7120be
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/meme-bingo-web.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/web-apps/meme-bingo-web.nix b/nixos/modules/services/web-apps/meme-bingo-web.nix
index 68be85906075..7573e325e860 100644
--- a/nixos/modules/services/web-apps/meme-bingo-web.nix
+++ b/nixos/modules/services/web-apps/meme-bingo-web.nix
@@ -36,6 +36,14 @@ in
         default = "http://localhost:41678/";
         example = "https://bingo.example.com/";
       };
+      address = mkOption {
+        description = ''
+          The address the webserver will bind to.
+        '';
+        type = types.str;
+        default = "localhost";
+        example = "::";
+      };
       port = mkOption {
         description = ''
           Port to be used for the web server.
@@ -44,16 +52,22 @@ in
         default = 41678;
         example = 21035;
       };
+      openFirewall = mkEnableOption ''
+        Opens the specified port in the firewall.
+      '';
     };
   };
 
   config = mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+
     systemd.services.meme-bingo-web = {
       description = "A web app for playing meme bingos";
       wantedBy = [ "multi-user.target" ];
 
       environment = {
         MEME_BINGO_BASE = cfg.baseUrl;
+        MEME_BINGO_ADDRESS = cfg.address;
         MEME_BINGO_PORT = toString cfg.port;
       };
       path = [ cfg.package ];
