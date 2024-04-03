From: "Graham Reed" <greed@hypervolt.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-nats-exporter: populate -version flag
Date: Wed, 03 Apr 2024 16:02:12 +0000
Message-ID: <301278.patch.d8c5e4e8b50b@nixpkgs.nixlore.dev>
In-Reply-To: <301278@nixpkgs.nixlore.dev>
References: <301278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301278/commits/d8c5e4e8b50b1b2e6a8c5c8896b09c630536b2e7
X-GitHub-Login: greed42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that `prometheus-nats-exporter -version` shows the version rather than the `0.0.0` default from main.go.
---
 pkgs/servers/monitoring/prometheus/nats-exporter.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/monitoring/prometheus/nats-exporter.nix b/pkgs/servers/monitoring/prometheus/nats-exporter.nix
index b9b4fcc71f43..cbde80c5e2c2 100644
--- a/pkgs/servers/monitoring/prometheus/nats-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/nats-exporter.nix
@@ -13,6 +13,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-VygRE6YviSSIYpMbTEPndR6WUmLAZDwgvuJcwBuizck=";
 
+  ldflags = [ "-X main.version=${version}" ];
+
   preCheck = ''
     # Fix `insecure algorithm SHA1-RSA` problem
     export GODEBUG=x509sha1=1;
