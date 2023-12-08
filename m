From: "Robert Obryk" <robryk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/certspotter: depend on network-online and retry starting
Date: Fri, 08 Dec 2023 23:32:26 +0000
Message-ID: <273038.patch.3d0cbe75683a@nixpkgs.nixlore.dev>
In-Reply-To: <273038@nixpkgs.nixlore.dev>
References: <273038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273038/commits/3d0cbe75683ac70d547d0d25c5742c9b45a47b2c
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently Certspotter fails to start if it's unable to fetch the loglist
(see SSLMate/certspotter#83). `network.target` is considered up earlier
than we have routable connection to the Internet. `network-online.target`
has unclear meaning (see https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/)
that is likely closer to what we want. So, in addition to depending on
`network-online.target` (which should significantly reduce the number of
spurious failures), we enable retries.
---
 nixos/modules/services/monitoring/certspotter.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/certspotter.nix b/nixos/modules/services/monitoring/certspotter.nix
index 5551f0e37c51..3bdb875dd4a9 100644
--- a/nixos/modules/services/monitoring/certspotter.nix
+++ b/nixos/modules/services/monitoring/certspotter.nix
@@ -115,7 +115,9 @@ in
 
     systemd.services.certspotter = {
       description = "Cert Spotter - Certificate Transparency Monitor";
-      after = [ "network.target" ];
+      after = [
+        "network-online.target" # https://github.com/SSLMate/certspotter/issues/83
+      ];
       wantedBy = [ "multi-user.target" ];
       environment.CERTSPOTTER_CONFIG_DIR = configDir;
       environment.SENDMAIL_PATH = if cfg.sendmailPath != null then cfg.sendmailPath else "/run/current-system/sw/bin/false";
@@ -134,6 +136,9 @@ in
         User = "certspotter";
         Group = "certspotter";
         StateDirectory = "certspotter";
+        # see https://github.com/SSLMate/certspotter/issues/83
+        Restart = "on-failure";
+        RestartSec = "5m";
       };
     };
   };
