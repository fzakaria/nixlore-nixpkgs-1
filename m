From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale-auth: restart on-failure and wait for tailscaled
Date: Tue, 25 Mar 2025 10:11:12 +0000
Message-ID: <393038.patch.133974d0174b@nixpkgs.nixlore.dev>
In-Reply-To: <393038@nixpkgs.nixlore.dev>
References: <393038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393038/commits/133974d0174b36f6a15d75d7826d3087462f4949
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tailscale-auth.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/tailscale-auth.nix b/nixos/modules/services/networking/tailscale-auth.nix
index 32ddbdfd155d..b9657ff4bc16 100644
--- a/nixos/modules/services/networking/tailscale-auth.nix
+++ b/nixos/modules/services/networking/tailscale-auth.nix
@@ -68,6 +68,7 @@ in
     systemd.services.tailscale-nginx-auth = {
       description = "Tailscale NGINX Authentication service";
       requires = [ "tailscale-nginx-auth.socket" ];
+      after = [ "tailscaled.service" ];
 
       serviceConfig = {
         ExecStart = getExe cfg.package;
@@ -107,6 +108,8 @@ in
           "~@privileged"
           "~@setuid"
         ];
+
+        Restart = "on-failure";
       };
     };
   };
