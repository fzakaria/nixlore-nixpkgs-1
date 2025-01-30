From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: link related packages in cfg.package
Date: Thu, 30 Jan 2025 17:47:07 +0000
Message-ID: <378070.patch.059f3a763e18@nixpkgs.nixlore.dev>
In-Reply-To: <378070@nixpkgs.nixlore.dev>
References: <378070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378070/commits/059f3a763e1866d110da97b352b35cd434053808
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 7bf52b43f3f7..0f068ca2e521 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -655,6 +655,16 @@ in
           Supported Nginx forks include `angie`, `openresty` and `tengine`.
           For HTTP/3 support use `nginxQuic` or `angieQuic`.
         '';
+        relatedPackages = [
+          "angie"
+          "angieQuic"
+          "nginxStable"
+          "nginxMainline"
+          "nginxQuic"
+          "nginxShibboleth"
+          "openresty"
+          "tengine"
+        ];
       };
 
       additionalModules = mkOption {
