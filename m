From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] nixosTests.gnome-extensions: use hardware acceleration in interactive mode
Date: Fri, 05 Jan 2024 20:54:52 +0000
Message-ID: <279009.patch.edef048a44e0@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/edef048a44e0240f2ad47d815c2928b6d5a1cd7b
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gnome-extensions.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/gnome-extensions.nix b/nixos/tests/gnome-extensions.nix
index a9bb5e3766b7..6af2007a08ef 100644
--- a/nixos/tests/gnome-extensions.nix
+++ b/nixos/tests/gnome-extensions.nix
@@ -50,9 +50,12 @@ import ./make-test-python.nix (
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
