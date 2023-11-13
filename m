From: "Peter Storm" <peter.storm@peterstorm.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix `warp-routing` attribute not being included in config file
Date: Mon, 13 Nov 2023 14:23:15 +0000
Message-ID: <267223.patch.b34c64b86662@nixpkgs.nixlore.dev>
In-Reply-To: <267223@nixpkgs.nixlore.dev>
References: <267223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267223/commits/b34c64b866625e6a5c6384ca67a394bf9c55c4f7
X-GitHub-Login: peterstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflared.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index b3f0e37d8e9e..c8d4f3c813e9 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -179,7 +179,7 @@ in
           warp-routing = {
             enabled = mkOption {
               type = with types; nullOr bool;
-              default = null;
+              default = false;
               description = lib.mdDoc ''
                 Enable warp routing.
 
@@ -284,6 +284,7 @@ in
             fullConfig = {
               tunnel = name;
               "credentials-file" = tunnel.credentialsFile;
+              warp-routing = tunnel.warp-routing;
               ingress =
                 (map
                   (key: {
