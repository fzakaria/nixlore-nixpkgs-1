From: "stackcoder" <stackcoder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: add noCentralLog option
Date: Mon, 26 Feb 2024 11:23:54 +0000
Message-ID: <291548.patch.3bcb2a61a58e@nixpkgs.nixlore.dev>
In-Reply-To: <291548@nixpkgs.nixlore.dev>
References: <291548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291548/commits/3bcb2a61a58e467fd6e05cf5f5ce4a6b590e7469
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tailscale.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index f11fe57d6ce5..bb21d214f350 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -29,6 +29,12 @@ in {
       description = lib.mdDoc "Username or user ID of the user allowed to to fetch Tailscale TLS certificates for the node.";
     };
 
+    noCentralLog = mkOption {
+      default = false;
+      type = types.bool;
+      description = lib.mdDoc "Opt-out of centralized logging. If you block client logging, Tailscale may not be able to provide technical support.";
+    };
+
     package = lib.mkPackageOption pkgs "tailscale" {};
 
     openFirewall = mkOption {
@@ -83,6 +89,8 @@ in {
         ''"FLAGS=--tun ${lib.escapeShellArg cfg.interfaceName}"''
       ] ++ (lib.optionals (cfg.permitCertUid != null) [
         "TS_PERMIT_CERT_UID=${cfg.permitCertUid}"
+      ]) ++ (lib.optionals (cfg.noCentralLog == true) [
+        "TS_NO_LOGS_NO_SUPPORT=true"
       ]);
       # Restart tailscaled with a single `systemctl restart` at the
       # end of activation, rather than a `stop` followed by a later
