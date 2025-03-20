From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dnsmasq: Fix failure on read-only /etc when resolveLocalQueries=false
Date: Thu, 20 Mar 2025 17:04:38 +0000
Message-ID: <391610.patch.5b3b22ef9a94@nixpkgs.nixlore.dev>
In-Reply-To: <391610@nixpkgs.nixlore.dev>
References: <391610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391610/commits/5b3b22ef9a9444f5643f01090cc6051cfea669d7
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dnsmasq.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index dfa6b8035168..7bb0c55a480d 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -149,7 +149,7 @@ in
           mkdir -m 755 -p ${stateDir}
           touch ${stateDir}/dnsmasq.leases
           chown -R dnsmasq ${stateDir}
-          touch /etc/dnsmasq-{conf,resolv}.conf
+          ${if cfg.resolveLocalQueries then "touch /etc/dnsmasq-{conf,resolv}.conf" else ""}
           dnsmasq --test
         '';
         serviceConfig = {
