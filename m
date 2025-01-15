From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/matomo: migrate tests from handleTest to runTest
Date: Wed, 15 Jan 2025 11:17:19 +0000
Message-ID: <374022.patch.7c2e8f1b5501@nixpkgs.nixlore.dev>
In-Reply-To: <374022@nixpkgs.nixlore.dev>
References: <374022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374022/commits/7c2e8f1b55016a0a7145e46127db986737693ad5
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/matomo.nix    | 13 +++----------
 2 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 837bdc7e9fdd..acef9bb13f66 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -585,7 +585,7 @@ in {
   mate = handleTest ./mate.nix {};
   mate-wayland = handleTest ./mate-wayland.nix {};
   matter-server = handleTest ./matter-server.nix {};
-  matomo = handleTest ./matomo.nix {};
+  matomo = runTest ./matomo.nix;
   matrix-appservice-irc = runTest ./matrix/appservice-irc.nix;
   matrix-conduit = handleTest ./matrix/conduit.nix {};
   matrix-synapse = handleTest ./matrix/synapse.nix {};
diff --git a/nixos/tests/matomo.nix b/nixos/tests/matomo.nix
index a3351b573265..9562cb7e4e2b 100644
--- a/nixos/tests/matomo.nix
+++ b/nixos/tests/matomo.nix
@@ -1,12 +1,5 @@
+{ lib, ... }:
 {
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../.. { inherit system config; },
-}:
-
-with import ../lib/testing-python.nix { inherit system pkgs; };
-
-makeTest {
   name = "matomo";
 
   nodes.machine =
@@ -54,12 +47,12 @@ makeTest {
   '';
 
   meta.maintainers =
-    with pkgs.lib.maintainers;
+    with lib.maintainers;
     [
       florianjacob
       mmilata
       twey
       boozedog
     ]
-    ++ pkgs.lib.teams.flyingcircus.members;
+    ++ lib.teams.flyingcircus.members;
 }
