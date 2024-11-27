From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] promtail: fix implementation (env overriding)
Date: Wed, 27 Nov 2024 18:26:36 +0000
Message-ID: <359641.patch.6906681493a5@nixpkgs.nixlore.dev>
In-Reply-To: <359641@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641/commits/6906681493a572e3e39081568fe4ec44f4838d24
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/loki/promtail.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/loki/promtail.nix b/pkgs/servers/monitoring/loki/promtail.nix
index fb149cdd45be..1058ceed3e48 100644
--- a/pkgs/servers/monitoring/loki/promtail.nix
+++ b/pkgs/servers/monitoring/loki/promtail.nix
@@ -1,7 +1,9 @@
 { grafana-loki }:
 
-grafana-loki.overrideAttrs (o: {
+grafana-loki.overrideAttrs (previousAttrs: {
   pname = "promtail";
   subPackages = [ "clients/cmd/promtail" ];
-  env.CGO_ENABLED = 1;
+  env = previousAttrs.env or { } // {
+    CGO_ENABLED = 1;
+  };
 })
