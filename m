From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] nixosTests.gnome: use hardware acceleration in interactive mode
Date: Fri, 05 Jan 2024 20:54:51 +0000
Message-ID: <279009.patch.40ad76517233@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/40ad7651723385b1cbafa0c2eb6acc8c29d7e258
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gnome.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/gnome.nix b/nixos/tests/gnome.nix
index 91182790cb24..e6488b7353c2 100644
--- a/nixos/tests/gnome.nix
+++ b/nixos/tests/gnome.nix
@@ -35,9 +35,12 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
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
     # Keep line widths somewhat manageable
     user = nodes.machine.users.users.alice;
