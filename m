From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/qemu-vm: fix test
Date: Tue, 27 May 2025 14:28:32 +0000
Message-ID: <411422.patch.cfb57a62e4b1@nixpkgs.nixlore.dev>
In-Reply-To: <411422@nixpkgs.nixlore.dev>
References: <411422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411422/commits/cfb57a62e4b155b5b59d5ad726d4d57527fedf86
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/qemu-vm-external-disk-image.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/qemu-vm-external-disk-image.nix b/nixos/tests/qemu-vm-external-disk-image.nix
index 94cbbfd88437..9643b728b9e4 100644
--- a/nixos/tests/qemu-vm-external-disk-image.nix
+++ b/nixos/tests/qemu-vm-external-disk-image.nix
@@ -57,6 +57,8 @@ in
       # with virtualisation.fileSystems.
       virtualisation.fileSystems = lib.mkForce { };
 
+      system.switch.enable = true;
+
       imports = [ externalModule ];
     };
 
