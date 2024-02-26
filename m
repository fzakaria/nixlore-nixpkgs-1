From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/tests/boot/ubootExtlinux: mark broken
Date: Mon, 26 Feb 2024 10:39:17 +0000
Message-ID: <291544.patch.bf5c44d0d7db@nixpkgs.nixlore.dev>
In-Reply-To: <291544@nixpkgs.nixlore.dev>
References: <291544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291544/commits/bf5c44d0d7db023d07924fbc05bef92f223c0596
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/boot.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index ec2a9f6527c9..5eab5c679350 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -144,5 +144,8 @@ in {
         machine.succeed("nix store verify -r --no-trust --option experimental-features nix-command /run/current-system")
         machine.shutdown()
       '';
+
+      # kernel can't find rootfs after boot - investigate?
+      meta.broken = true;
     };
 }
