From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] nixos/tests/powerdns: fix for networkd?
Date: Thu, 02 Nov 2023 07:58:54 +0000
Message-ID: <264967.patch.8e724e8f7df1@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967/commits/8e724e8f7df1d2c38ea4c926a9c300f7e2668e9c
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/powerdns-admin.nix | 2 ++
 nixos/tests/powerdns.nix       | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/nixos/tests/powerdns-admin.nix b/nixos/tests/powerdns-admin.nix
index d326d74a9826..cfeed91ee27b 100644
--- a/nixos/tests/powerdns-admin.nix
+++ b/nixos/tests/powerdns-admin.nix
@@ -26,6 +26,8 @@ let
           secretKeyFile = "/etc/powerdns-admin/secret";
           saltFile = "/etc/powerdns-admin/salt";
         };
+        # Occupies port 53 otherwise
+        services.resolved.enable = false;
         # It's insecure to have secrets in the world-readable nix store, but this is just a test
         environment.etc."powerdns-admin/secret".text = "secret key";
         environment.etc."powerdns-admin/salt".text = "salt";
diff --git a/nixos/tests/powerdns.nix b/nixos/tests/powerdns.nix
index 599d5ea67efe..6200300d1da2 100644
--- a/nixos/tests/powerdns.nix
+++ b/nixos/tests/powerdns.nix
@@ -13,6 +13,9 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       zone-cache-refresh-interval=0
     '';
 
+    # Occupies port 53 otherwise
+    services.resolved.enable = false;
+
     services.mysql = {
       enable = true;
       package = pkgs.mariadb;
