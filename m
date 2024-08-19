From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! nixosTests.systemd-boot.memtest86: only run on `x86_64-linux`
Date: Mon, 19 Aug 2024 14:11:19 +0000
Message-ID: <335825.patch.9f58d1ea95aa@nixpkgs.nixlore.dev>
In-Reply-To: <335825@nixpkgs.nixlore.dev>
References: <335825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335825/commits/9f58d1ea95aa160fd7f6445ab5723050caa61ceb
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-boot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index bfccb07aa56a..ee724a63f67f 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -269,7 +269,7 @@ in
     '';
   };
 
-  memtest86 = with pkgs.lib; mkIf (meta.availableOn { inherit system; } pkgs.memtest86plus) (makeTest {
+  memtest86 = with pkgs.lib; optionalAttrs (meta.availableOn { inherit system; } pkgs.memtest86plus) (makeTest {
     name = "systemd-boot-memtest86";
     meta.maintainers = with maintainers; [ julienmalka ];
 
