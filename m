From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] hopefully fix ci
Date: Wed, 26 Feb 2025 01:38:13 +0000
Message-ID: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/8ecffc1fc037e6c9c68da93cef645ad4d0fc961b
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 66f9daa229b5..53ffdeaa9aa3 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -456,8 +456,8 @@ in
               config =
                 let
                   desync =
-                    if builtins.pathExists /var/lib/nixos/desyncs/${name}.nix then
-                      import /var/lib/nixos/desyncs/${name}.nix
+                    if builtins.pathExists /var/lib/nixos/desyncs + "${name}.nix" then
+                      import /var/lib/nixos/desyncs + "${name}.nix"
                     else
                       {
                         # If we have no desync saved, it means that any configuration that builds
