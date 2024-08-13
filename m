From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ups: restart upsdrv.service on config changes
Date: Tue, 13 Aug 2024 10:41:08 +0000
Message-ID: <334354.patch.c70d34f6151c@nixpkgs.nixlore.dev>
In-Reply-To: <334354@nixpkgs.nixlore.dev>
References: <334354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334354/commits/c70d34f6151c77f9a330175d906455b2a882df11
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or else new configuration won't take effect until the next boot (or if
the user manually restarts the service).
---
 nixos/modules/services/monitoring/ups.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index 35a2d61da1de..359cb9085fcf 100644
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
