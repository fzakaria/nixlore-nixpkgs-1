From: "shitpostalotl" <shitpostalotl@unix.dog>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] keyd: replace toINI with program-specific configuration genorator
Date: Sun, 29 Sep 2024 08:05:17 +0000
Message-ID: <345243.patch.8001b9a46b99@nixpkgs.nixlore.dev>
In-Reply-To: <345243@nixpkgs.nixlore.dev>
References: <345243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345243/commits/8001b9a46b997c1b7ad4f19ec9e1e22ba634ee8b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/keyd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
index 92b62fe2e977..0e25d9710c2a 100644
--- a/nixos/modules/services/hardware/keyd.nix
+++ b/nixos/modules/services/hardware/keyd.nix
@@ -101,7 +101,7 @@ in
             [ids]
             ${lib.concatStringsSep "\n" options.ids}
 
-            ${lib.generators.toINI {} options.settings}
+            ${lib.concatLines (lib.attrsets.mapAttrsToList (section: binds: "[${section}]\n"+(lib.concatLines (lib.attrsets.mapAttrsToList (key: value: "${key} = ${value}") binds))) options.settings)}
             ${options.extraConfig}
           '';
         })
