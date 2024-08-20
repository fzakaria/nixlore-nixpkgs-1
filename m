From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ups: restart upsdrv.service on config changes
Date: Tue, 20 Aug 2024 20:08:39 +0000
Message-ID: <336148.patch.578cb9aaf2d4@nixpkgs.nixlore.dev>
In-Reply-To: <336148@nixpkgs.nixlore.dev>
References: <336148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336148/commits/578cb9aaf2d4f8cd223f023f747009c75ae5e3e5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or else new configuration won't take effect until the next boot (or if
the user manually restarts the service).

(cherry picked from commit dc7379e04f7fa74da6a19364994467e94db61381)
---
 nixos/modules/services/monitoring/ups.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index 0a0d5eadccd3..3c102be691c3 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -560,6 +560,9 @@ in
       };
       environment.NUT_CONFPATH = "/etc/nut";
       environment.NUT_STATEPATH = "/var/lib/nut";
+      restartTriggers = [
+        config.environment.etc."nut/ups.conf".source
+      ];
     };
 
     environment.etc = {
