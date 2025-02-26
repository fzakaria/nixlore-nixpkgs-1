From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] use a declarative container for the example
Date: Wed, 26 Feb 2025 01:37:53 +0000
Message-ID: <385143.patch.f1da502caced@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/f1da502caced0b3ce304fe168638e108fb091e1b
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index f2147be27054..6ae4149db1e6 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -287,9 +287,15 @@ in
               requireBuilds = pkgs: [ pkgs.matrix-synapse ];
             };
 
-            nixpkgs.overlays = [(self: super: {
-              matrix-synapse-unwrapped = system.autoUpgrade.desync.for-synapse.pkgs.matrix-synapse-unwrapped;
-            })];
+            containers.matrix-synapse = {
+              autoStart = true;
+              nixpkgs = system.autoUpgrade.desync.for-synapse.pkgs;
+              config = {
+                services.matrix-synapse = {
+                  # ...
+                };
+              };
+            };
           }
           ```
         '';
