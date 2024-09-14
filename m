From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/netbird: remove misuzu as maintainer
Date: Sat, 14 Sep 2024 11:38:39 +0000
Message-ID: <341812.patch.8d5f7b94be80@nixpkgs.nixlore.dev>
In-Reply-To: <341812@nixpkgs.nixlore.dev>
References: <341812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341812/commits/8d5f7b94be801198adc5463e0b895949a0ebee78
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netbird.nix | 4 +---
 nixos/tests/netbird.nix                       | 4 +---
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index e68c39946fe3..d39c373dbc94 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -35,9 +35,7 @@ let
   cfg = config.services.netbird;
 in
 {
-  meta.maintainers = with maintainers; [
-    misuzu
-  ];
+  meta.maintainers = with maintainers; [ ];
   meta.doc = ./netbird.md;
 
   options.services.netbird = {
diff --git a/nixos/tests/netbird.nix b/nixos/tests/netbird.nix
index 7342e8d04a39..887747437c22 100644
--- a/nixos/tests/netbird.nix
+++ b/nixos/tests/netbird.nix
@@ -2,9 +2,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
 {
   name = "netbird";
 
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ misuzu ];
-  };
+  meta.maintainers = with pkgs.lib.maintainers; [ ];
 
   nodes = {
     node = { ... }: {
