From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.hound: migrate from 'config' to 'settings'
Date: Tue, 28 Jan 2025 18:52:24 +0000
Message-ID: <377611.patch.5555b70e3026@nixpkgs.nixlore.dev>
In-Reply-To: <377611@nixpkgs.nixlore.dev>
References: <377611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377611/commits/5555b70e3026e84dd0e166906eb8ca1e038749c6
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes this eval warning:

  evaluation warning: The option `services.hound.config' defined in `makeTest parameters' has been changed to `services.hound.settings' that has a different type. Please read `services.hound.settings' documentation and update your configuration accordingly.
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
