From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/teeworlds: use `lib.getExe` instead of hardcoded path
Date: Wed, 14 Aug 2024 10:15:36 +0000
Message-ID: <334590.patch.a719f91a85a2@nixpkgs.nixlore.dev>
In-Reply-To: <334590@nixpkgs.nixlore.dev>
References: <334590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334590/commits/a719f91a85a2c303f00fa72e98b6acdf3ee56528
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/teeworlds.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/teeworlds.nix b/nixos/modules/services/games/teeworlds.nix
index 77942c46a083..f12647149573 100644
--- a/nixos/modules/services/games/teeworlds.nix
+++ b/nixos/modules/services/games/teeworlds.nix
@@ -418,7 +418,7 @@ in
             -i ${teeworldsConf} \
             -o /run/teeworlds/teeworlds.yaml
         '';
-        ExecStart = "${cfg.package}/bin/teeworlds_srv -f /run/teeworlds/teeworlds.yaml";
+        ExecStart = "${lib.getExe cfg.package} -f /run/teeworlds/teeworlds.yaml";
 
         # Hardening
         CapabilityBoundingSet = false;
