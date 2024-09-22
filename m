From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lvm: enable lvm when using systemd in stage 1 initrd
Date: Sun, 22 Sep 2024 16:39:10 +0000
Message-ID: <343760.patch.3f90386b24b0@nixpkgs.nixlore.dev>
In-Reply-To: <343760@nixpkgs.nixlore.dev>
References: <343760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343760/commits/3f90386b24b02118f386a44ffbd9d8a40f289981
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/343566
---
 nixos/modules/tasks/lvm.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
index 0b628725969a..4d1018978eaf 100644
--- a/nixos/modules/tasks/lvm.nix
+++ b/nixos/modules/tasks/lvm.nix
@@ -31,6 +31,8 @@ in {
 
       Whether to enable booting from LVM2 in the initrd.
     '';
+    default = config.boot.initrd.systemd.enable && config.services.lvm.enable;
+    defaultText = lib.literalExpression "config.boot.initrd.systemd.enable && config.services.lvm.enable";
   };
 
   config = mkMerge [
