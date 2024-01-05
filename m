From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] nixosTests.mate-wayland: use hardware acceleration in interactive mode
Date: Fri, 05 Jan 2024 20:54:56 +0000
Message-ID: <279009.patch.2373dc103f51@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/2373dc103f518daacd344cc986ce342ca3ee5a82
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mate-wayland.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/mate-wayland.nix b/nixos/tests/mate-wayland.nix
index 70d9ebb7fa80..e96fb12bf10e 100644
--- a/nixos/tests/mate-wayland.nix
+++ b/nixos/tests/mate-wayland.nix
@@ -23,6 +23,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     hardware.pulseaudio.enable = true;
   };
 
+  interactive.nodes.machine = {
+    virtualisation.opengl = true;
+  };
+
   enableOCR = true;
 
   testScript = { nodes, ... }:
