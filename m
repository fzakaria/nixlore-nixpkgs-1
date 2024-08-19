From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! nixosTests.systemd-boot.memtest86: only run on `x86_64-linux`
Date: Mon, 19 Aug 2024 14:11:18 +0000
Message-ID: <335825.patch.eb2df5358455@nixpkgs.nixlore.dev>
In-Reply-To: <335825@nixpkgs.nixlore.dev>
References: <335825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335825/commits/eb2df535845538261a9ad87058b1dd53bc27ec2e
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-boot.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index a60fa06ee2b1..bfccb07aa56a 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -269,9 +269,9 @@ in
     '';
   };
 
-  memtest86 = pkgs.lib.mkIf (system == "x86_64-linux") (makeTest {
+  memtest86 = with pkgs.lib; mkIf (meta.availableOn { inherit system; } pkgs.memtest86plus) (makeTest {
     name = "systemd-boot-memtest86";
-    meta.maintainers = with pkgs.lib.maintainers; [ julienmalka ];
+    meta.maintainers = with maintainers; [ julienmalka ];
 
     nodes.machine = { pkgs, lib, ... }: {
       imports = [ common ];
