From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: fix nixos-rebuild-specialisations test
Date: Tue, 10 Sep 2024 14:55:32 +0000
Message-ID: <341029.patch.1f38ed70139f@nixpkgs.nixlore.dev>
In-Reply-To: <341029@nixpkgs.nixlore.dev>
References: <341029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341029/commits/1f38ed70139f73474113a5ee04df2a94c99717b0
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://hydra.nixos.org/build/272096143
---
 nixos/tests/nixos-rebuild-specialisations.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/nixos-rebuild-specialisations.nix b/nixos/tests/nixos-rebuild-specialisations.nix
index 9192b8a8a030..ab67bbaba676 100644
--- a/nixos/tests/nixos-rebuild-specialisations.nix
+++ b/nixos/tests/nixos-rebuild-specialisations.nix
@@ -21,6 +21,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
         pkgs.grub2
       ];
 
+      system.switch.enable = true;
+
       virtualisation = {
         cores = 2;
         memorySize = 4096;
