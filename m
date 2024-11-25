From: "Lorenz Leutgeb" <lorenz@leutgeb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/monero: Add extraArgs option
Date: Mon, 25 Nov 2024 22:03:34 +0000
Message-ID: <359130.patch.40c71e93bf0e@nixpkgs.nixlore.dev>
In-Reply-To: <359130@nixpkgs.nixlore.dev>
References: <359130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359130/commits/40c71e93bf0ec0cfecb64145780827e47e90994b
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/monero.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
index df4685d6efb6..88a7d37c8705 100644
--- a/nixos/modules/services/networking/monero.nix
+++ b/nixos/modules/services/networking/monero.nix
@@ -195,6 +195,17 @@ in
         '';
       };
 
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = [ "--tx-proxy tor,127.0.0.1:9050,10" ];
+        description = ''
+          List of arguments that will be passed when executing monerod.
+          This is useful for configuration that cannot be set via configuration
+          file.
+        '';
+      };
+
     };
 
   };
@@ -222,7 +233,7 @@ in
       serviceConfig = {
         User  = "monero";
         Group = "monero";
-        ExecStart = "${cfg.package}/bin/monerod --config-file=${configFile} --non-interactive";
+        ExecStart = "${cfg.package}/bin/monerod --config-file=${configFile} --non-interactive ${lib.concatStringsSep " " cfg.extraArgs}";
         Restart = "always";
         SuccessExitStatus = [ 0 1 ];
       };
