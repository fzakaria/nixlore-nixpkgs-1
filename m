From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: disable log upload by default
Date: Fri, 27 Oct 2023 06:50:28 +0000
Message-ID: <263717.patch.4d84f135861d@nixpkgs.nixlore.dev>
In-Reply-To: <263717@nixpkgs.nixlore.dev>
References: <263717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263717/commits/4d84f135861d005c5448f8c86478069a874a44a2
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tailscale.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 8b35cc8d6669..45a06f0df033 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -29,6 +29,18 @@ in {
       description = lib.mdDoc "Username or user ID of the user allowed to to fetch Tailscale TLS certificates for the node.";
     };
 
+    enableLogUpload = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Enables upload of logs to the central log collection server at log.tailscale.io.
+        Tailscale will use this logs in case of technical customer support to gather insights on whats happening on a given tailnet.
+        Disabling logging means limited technical support will be available.
+
+        See https://tailscale.com/kb/1011/log-mesh-traffic/#opting-out-of-client-logging for details.
+      '';
+    };
+
     package = lib.mkPackageOptionMD pkgs "tailscale" {};
 
     useRoutingFeatures = mkOption {
@@ -78,7 +90,8 @@ in {
         ''"FLAGS=--tun ${lib.escapeShellArg cfg.interfaceName}"''
       ] ++ (lib.optionals (cfg.permitCertUid != null) [
         "TS_PERMIT_CERT_UID=${cfg.permitCertUid}"
-      ]);
+      ]) ++ (lib.optionals (!cfg.enableLogUpload) [ "TS_NO_LOGS_NO_SUPPORT=true" ]);
+
       # Restart tailscaled with a single `systemctl restart` at the
       # end of activation, rather than a `stop` followed by a later
       # `start`. Activation over Tailscale can hang for tens of
