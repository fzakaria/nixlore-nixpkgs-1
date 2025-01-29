From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.hound: migrate from 'config' to 'settings'
Date: Wed, 29 Jan 2025 08:52:46 +0000
Message-ID: <377701.patch.68d104b39085@nixpkgs.nixlore.dev>
In-Reply-To: <377701@nixpkgs.nixlore.dev>
References: <377701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377701/commits/68d104b39085b1e71c1ebccf5b92647cd63e5a0e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes this eval warning:

  evaluation warning: The option `services.hound.config' defined in `makeTest parameters' has been changed to `services.hound.settings' that has a different type. Please read `services.hound.settings' documentation and update your configuration accordingly.

(cherry picked from commit 5555b70e3026e84dd0e166906eb8ca1e038749c6)
---
 nixos/tests/hound.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/hound.nix b/nixos/tests/hound.nix
index 75400eca232b..b73ba27bed29 100644
--- a/nixos/tests/hound.nix
+++ b/nixos/tests/hound.nix
@@ -11,17 +11,15 @@ import ./make-test-python.nix (
       {
         services.hound = {
           enable = true;
-          config = ''
-            {
-              "max-concurrent-indexers": 1,
-              "dbpath": "/var/lib/hound/data",
-              "repos": {
-                "nix": {
-                  "url": "file:///var/lib/hound/my-git"
-                }
-              }
-            }
-          '';
+          settings = {
+            "max-concurrent-indexers" = 1;
+            "dbpath" = "/var/lib/hound/data";
+            "repos" = {
+              "nix" = {
+                "url" = "file:///var/lib/hound/my-git";
+              };
+            };
+          };
         };
 
         systemd.services.houndseed = {
