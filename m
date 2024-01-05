From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] nixosTests.gnome-xorg: use hardware acceleration in interactive mode
Date: Fri, 05 Jan 2024 20:54:53 +0000
Message-ID: <279009.patch.901fadafd44c@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/901fadafd44c586e32a2ddcd243e38d6c2906aa4
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gnome-xorg.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/gnome-xorg.nix b/nixos/tests/gnome-xorg.nix
index 6ca700edcac3..51a1f586ce7d 100644
--- a/nixos/tests/gnome-xorg.nix
+++ b/nixos/tests/gnome-xorg.nix
@@ -7,7 +7,6 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
   nodes.machine = { nodes, ... }: let
     user = nodes.machine.users.users.alice;
   in
-
     { imports = [ ./common/user-account.nix ];
 
       services.xserver.enable = true;
@@ -39,9 +38,12 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
           };
         };
       };
-
     };
 
+  interactive.nodes.machine = {
+    virtualisation.opengl = true;
+  };
+
   testScript = { nodes, ... }: let
     user = nodes.machine.users.users.alice;
     uid = toString user.uid;
