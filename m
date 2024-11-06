From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.retroarch: format using nixfmt
Date: Wed, 06 Nov 2024 19:12:52 +0000
Message-ID: <354067.patch.dd4d691d9b3b@nixpkgs.nixlore.dev>
In-Reply-To: <354067@nixpkgs.nixlore.dev>
References: <354067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354067/commits/dd4d691d9b3bdf73b5f0587a70449f44bca4b5f6
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/retroarch.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/retroarch.nix b/nixos/tests/retroarch.nix
index 0e5f60aa8be2..330138e8b3b4 100644
--- a/nixos/tests/retroarch.nix
+++ b/nixos/tests/retroarch.nix
@@ -1,10 +1,14 @@
-import ./make-test-python.nix ({ pkgs, ... }:
+import ./make-test-python.nix (
+  { pkgs, ... }:
 
   {
     name = "retroarch";
-    meta = with pkgs.lib; { maintainers = teams.libretro.members ++ [ maintainers.j0hax ]; };
+    meta = with pkgs.lib; {
+      maintainers = teams.libretro.members ++ [ maintainers.j0hax ];
+    };
 
-    nodes.machine = { ... }:
+    nodes.machine =
+      { ... }:
 
       {
         imports = [ ./common/user-account.nix ];
@@ -23,11 +27,13 @@ import ./make-test-python.nix ({ pkgs, ... }:
         };
       };
 
-    testScript = { nodes, ... }:
+    testScript =
+      { nodes, ... }:
       let
         user = nodes.machine.config.users.users.alice;
         xdo = "${pkgs.xdotool}/bin/xdotool";
-      in ''
+      in
+      ''
         with subtest("Wait for login"):
             start_all()
             machine.wait_for_file("/tmp/xauth_*")
@@ -46,4 +52,5 @@ import ./make-test-python.nix ({ pkgs, ... }:
             )
             machine.screenshot("screen")
       '';
-  })
+  }
+)
