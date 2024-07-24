From: "m010-cpu" <81363508+m010-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/proxmox-image: add qemu machine type option
Date: Wed, 24 Jul 2024 17:08:36 +0000
Message-ID: <329702.patch.bfc43ebb3c4a@nixpkgs.nixlore.dev>
In-Reply-To: <329702@nixpkgs.nixlore.dev>
References: <329702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329702/commits/bfc43ebb3c4a94e21f0e5423e993f08a63cfe8e6
X-GitHub-Login: m010-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                | 5 +++++
 nixos/modules/virtualisation/proxmox-image.nix | 7 +++++++
 2 files changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cba9fce1d529..2702eefe76da 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12148,6 +12148,11 @@
     github = "m00wl";
     githubId = 46034439;
   };
+  m010-cpu = {
+    name = "m010-cpu";
+    github = "m010-cpu";
+    githubId = 81363508;
+  };
   m1cr0man = {
     email = "lucas+nix@m1cr0man.com";
     github = "m1cr0man";
diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index d390c78432ae..3f8205b4070c 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -60,6 +60,13 @@ with lib;
           Select BIOS implementation (seabios = Legacy BIOS, ovmf = UEFI).
         '';
       };
+      machine = mkOption {
+        type = types.enum [ "i440fx" "q35" ];
+        default = "i440fx ";
+        description = ''
+          Select QEMU machine type (q35 recommended for PCIe support).
+        '';
+      };
 
       # optional configs
       name = mkOption {
