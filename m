From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] nixosTests.cagebreak: use hardware acceleration in interactive mode
Date: Fri, 05 Jan 2024 20:54:50 +0000
Message-ID: <279009.patch.094fed87ffa1@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/094fed87ffa1a839a18ca264e8d048eb362c8c93
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cagebreak.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/cagebreak.nix b/nixos/tests/cagebreak.nix
index 825ff9bfd0c7..aff58eadcf72 100644
--- a/nixos/tests/cagebreak.nix
+++ b/nixos/tests/cagebreak.nix
@@ -37,6 +37,10 @@ in
     environment.systemPackages = [ pkgs.cagebreak pkgs.wayland-utils ];
   };
 
+  interactive.nodes.machine = {
+    virtualisation.opengl = true;
+  };
+
   enableOCR = true;
 
   testScript = { nodes, ... }: let
