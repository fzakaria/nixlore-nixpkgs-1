From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] nixosTests.mate use hardware acceleration in interactive mode
Date: Fri, 05 Jan 2024 20:54:55 +0000
Message-ID: <279009.patch.7ed3b04b56f3@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/7ed3b04b56f350605ba73baaa1535ffea8f27f9d
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mate.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/mate.nix b/nixos/tests/mate.nix
index 1252ec43cf3d..c79085d1be16 100644
--- a/nixos/tests/mate.nix
+++ b/nixos/tests/mate.nix
@@ -27,6 +27,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     hardware.pulseaudio.enable = true;
   };
 
+  interactive.nodes.machine = {
+    virtualisation.opengl = true;
+  };
+
   enableOCR = true;
 
   testScript = { nodes, ... }:
