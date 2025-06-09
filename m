From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/homepage-dashboard: add listen address option
Date: Mon, 09 Jun 2025 01:28:18 +0000
Message-ID: <415157.patch.2f77515aa0ff@nixpkgs.nixlore.dev>
In-Reply-To: <415157@nixpkgs.nixlore.dev>
References: <415157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415157/commits/2f77515aa0ff0047667d09fbc0e1be4d5747e6d5
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/homepage-dashboard.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
index 07ccf7112d05..f2e567ad77eb 100644
--- a/nixos/modules/services/misc/homepage-dashboard.nix
+++ b/nixos/modules/services/misc/homepage-dashboard.nix
@@ -22,6 +22,12 @@ in
         description = "Open ports in the firewall for Homepage.";
       };
 
+      listenAddress = lib.mkOption {
+        type = lib.types.str;
+        default = "localhost";
+        description = "Host name or address for Homepage to bind to.
+      };
+
       listenPort = lib.mkOption {
         type = lib.types.int;
         default = 8082;
@@ -225,6 +231,7 @@ in
       environment = {
         HOMEPAGE_CONFIG_DIR = "/etc/homepage-dashboard";
         NIXPKGS_HOMEPAGE_CACHE_DIR = "/var/cache/homepage-dashboard";
+        HOSTNAME = cfg.listenAddress;
         PORT = toString cfg.listenPort;
         LOG_TARGETS = "stdout";
         HOMEPAGE_ALLOWED_HOSTS = cfg.allowedHosts;
