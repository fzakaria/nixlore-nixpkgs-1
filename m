From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec-firewall-bouncer: fix nftables reload
Date: Fri, 11 Dec 2026 14:09:56 +0000
Message-ID: <600829.patch.566a58c17b56@nixpkgs.nixlore.dev>
In-Reply-To: <600829@nixpkgs.nixlore.dev>
References: <600829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600829/commits/566a58c17b56d42ea7756a67f032d73f6434e333
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When nftables.service reloads (for example due to a config change)
then all tables will be removed.
`crowdsec-firewall-bouncer` only adds all entries once in the beginning,
afterwards it only adds/removes new entries.
---
 .../modules/services/security/crowdsec-firewall-bouncer.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
index 5223fc39df38..573ff51b10c0 100644
--- a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
+++ b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
@@ -412,6 +412,12 @@ in
                 UMask = "0077";
               };
             };
+
+          # nftables removes all tables when reloading.
+          # The firewall bouncer only applies new rules to it after first initialisation so all current entries will be missing.
+          nftables.serviceConfig.ExecReload = lib.mkAfter [
+            "+systemctl try-restart --no-block crowdsec-firewall-bouncer.service"
+          ];
         };
     };
   };
