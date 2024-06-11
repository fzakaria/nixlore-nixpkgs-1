From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prowlarr: after 'network-online.target'
Date: Tue, 11 Jun 2024 16:57:06 +0000
Message-ID: <319103.patch.6eb5cff71114@nixpkgs.nixlore.dev>
In-Reply-To: <319103@nixpkgs.nixlore.dev>
References: <319103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319103/commits/6eb5cff71114afae2f5b4896e5b108543632d4e3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/prowlarr.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
index c94882a4f72a..ba894e46182f 100644
--- a/nixos/modules/services/misc/prowlarr.nix
+++ b/nixos/modules/services/misc/prowlarr.nix
@@ -24,7 +24,8 @@ in
   config = mkIf cfg.enable {
     systemd.services.prowlarr = {
       description = "Prowlarr";
-      after = [ "network.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
