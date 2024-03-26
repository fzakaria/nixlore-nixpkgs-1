From: "Sebastian Wendel" <swendel@srx.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixed module documentation and default value checks
Date: Tue, 26 Mar 2024 15:43:40 +0000
Message-ID: <299230.patch.d6ea20b53ea0@nixpkgs.nixlore.dev>
In-Reply-To: <299230@nixpkgs.nixlore.dev>
References: <299230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299230/commits/d6ea20b53ea0f3901ab6d75c7d2a0f62bbab6387
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/dnssec.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix b/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
index 1bfd3cda0e5d..096b19c8660e 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
@@ -41,7 +41,7 @@ in
       description = lib.mdDoc ''
         Listen address as host IP and port definition.
       '';
-      example = ":${cfg.port}";
+      example = ":9204";
     };
 
     resolvers = mkOption {
@@ -83,7 +83,7 @@ in
       ++ optionals (cfg.listenAddress != null) [
       "-listen-address ${escapeShellArg cfg.listenAddress}"
     ]
-      ++ optionals (cfg.resolvers != null) [
+      ++ optionals (cfg.resolvers != [ ]) [
       "-resolvers ${escapeShellArg (concatStringsSep "," cfg.resolvers)}"
     ]
       ++ optionals (cfg.timeout != null) [
