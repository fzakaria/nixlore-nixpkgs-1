From: "zimward" <96021122+zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ethercalc: configure ethercalc to use the state directory
Date: Thu, 13 Mar 2025 17:55:54 +0000
Message-ID: <389571.patch.b680425751b4@nixpkgs.nixlore.dev>
In-Reply-To: <389571@nixpkgs.nixlore.dev>
References: <389571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389571/commits/b680425751b402ba1f2b1038b684d07d3ac1cf6f
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/ethercalc.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/ethercalc.nix b/nixos/modules/services/web-apps/ethercalc.nix
index e9bd924041a5..8ea20ba0ab70 100644
--- a/nixos/modules/services/web-apps/ethercalc.nix
+++ b/nixos/modules/services/web-apps/ethercalc.nix
@@ -58,6 +58,9 @@ in
         StateDirectory = "ethercalc";
         WorkingDirectory = "/var/lib/ethercalc";
       };
+      environment = {
+        OPENSHIFT_DATA_DIR = "/var/lib/ethercalc";
+      };
     };
   };
 }
