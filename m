From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] nixosTests.cage: use hardware acceleration in interactive mode
Date: Fri, 05 Jan 2024 20:54:48 +0000
Message-ID: <279009.patch.d7e2bfc02b4c@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/d7e2bfc02b4c0daa5080da74f9ffbe8195cbc822
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cage.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/cage.nix b/nixos/tests/cage.nix
index 134bd8b2429f..73b0c2489c00 100644
--- a/nixos/tests/cage.nix
+++ b/nixos/tests/cage.nix
@@ -20,6 +20,10 @@ import ./make-test-python.nix ({ pkgs, ...} :
     };
   };
 
+  interactive.nodes.machine = {
+    virtualisation.opengl = true;
+  };
+
   enableOCR = true;
 
   testScript = { nodes, ... }: let
