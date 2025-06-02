From: "Carlos" <carloscamposherrera446@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headscale: limit number of service restarts
Date: Mon, 02 Jun 2025 19:34:13 +0000
Message-ID: <413336.patch.463af45228ec@nixpkgs.nixlore.dev>
In-Reply-To: <413336@nixpkgs.nixlore.dev>
References: <413336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413336/commits/463af45228ec64acdc706ab1e2ac7ed1569094e3
X-GitHub-Login: cch000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/headscale.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 33336ebdd119..db499a98680c 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -624,6 +624,11 @@ in
         exec ${lib.getExe cfg.package} serve --config ${configFile}
       '';
 
+      unitConfig = {
+        StartLimitIntervalSec = 100;
+        StartLimitBurst = 10;
+      };
+
       serviceConfig =
         let
           capabilityBoundingSet = [ "CAP_CHOWN" ] ++ lib.optional (cfg.port < 1024) "CAP_NET_BIND_SERVICE";
