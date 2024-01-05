From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] nixosTests.plasma5: use hardware acceleration in interactive mode
Date: Fri, 05 Jan 2024 20:54:54 +0000
Message-ID: <279009.patch.a5d7beff56de@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/a5d7beff56de147d1595b74822ece337a1cb0f96
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/plasma5.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/plasma5.nix b/nixos/tests/plasma5.nix
index fb8a5b73832e..337b24b720a1 100644
--- a/nixos/tests/plasma5.nix
+++ b/nixos/tests/plasma5.nix
@@ -7,7 +7,6 @@ import ./make-test-python.nix ({ pkgs, ...} :
   };
 
   nodes.machine = { ... }:
-
   {
     imports = [ ./common/user-account.nix ];
     services.xserver.enable = true;
@@ -22,6 +21,10 @@ import ./make-test-python.nix ({ pkgs, ...} :
     hardware.pulseaudio.enable = true; # needed for the factl test, /dev/snd/* exists without them but udev doesn't care then
   };
 
+  interactive.nodes.machine = {
+    virtualisation.opengl = true;
+  };
+
   testScript = { nodes, ... }: let
     user = nodes.machine.users.users.alice;
     xdo = "${pkgs.xdotool}/bin/xdotool";
