From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] nixosTests.phosh: use hardware acceleration in interactive mode
Date: Fri, 05 Jan 2024 20:54:46 +0000
Message-ID: <279009.patch.1e943365501b@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/1e943365501b6c43551bc2314a2c74ef192c96ca
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/phosh.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/phosh.nix b/nixos/tests/phosh.nix
index a7c0413f6a8a..beedc9a6f519 100644
--- a/nixos/tests/phosh.nix
+++ b/nixos/tests/phosh.nix
@@ -1,4 +1,4 @@
-import ./make-test-python.nix ({ pkgs, ...}: let
+import ./make-test-python.nix ({ pkgs, ... }: let
   pin = "1234";
 in {
   name = "phosh";
@@ -25,17 +25,14 @@ in {
         };
       };
 
-      systemd.services.phosh = {
-        environment = {
-          # Accelerated graphics fail on phoc 0.20 (wlroots 0.15)
-          "WLR_RENDERER" = "pixman";
-        };
-      };
-
       virtualisation.resolution = { x = 720; y = 1440; };
     };
   };
 
+  interactive.nodes.phone = {
+    virtualisation.opengl = true;
+  };
+
   enableOCR = true;
 
   testScript = ''
