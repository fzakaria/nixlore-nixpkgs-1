From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] nixosTests.tinywl: use hardware acceleration in interactive mode
Date: Fri, 05 Jan 2024 20:54:47 +0000
Message-ID: <279009.patch.8dc6f3c6e741@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/8dc6f3c6e741ddf32a15120fc40e785d959fe97c
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/tinywl.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/tinywl.nix b/nixos/tests/tinywl.nix
index 51efc1d6875d..6dde0835d767 100644
--- a/nixos/tests/tinywl.nix
+++ b/nixos/tests/tinywl.nix
@@ -31,6 +31,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
       '';
     };
 
+    interactive.nodes.machine = {
+      virtualisation.opengl = true;
+    };
+
     testScript = { nodes, ... }: ''
       start_all()
       machine.wait_for_unit("multi-user.target")
