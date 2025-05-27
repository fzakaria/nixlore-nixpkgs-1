From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/qemu-vm: allow using switch-to-configuration-ng
Date: Tue, 27 May 2025 14:28:31 +0000
Message-ID: <411422.patch.8a253658ef33@nixpkgs.nixlore.dev>
In-Reply-To: <411422@nixpkgs.nixlore.dev>
References: <411422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411422/commits/8a253658ef33bf2b2cc9d24a349a27c395a5fd45
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/modules/virtualisation/qemu-vm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 02f653922c34..fe5a6c4e105a 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1146,10 +1146,10 @@ in
           '';
         }
         {
-          assertion = cfg.installBootLoader -> config.system.switch.enable;
+          assertion = cfg.installBootLoader -> config.system.switch.enable || config.system.switch.enableNg;
           message = ''
-            `system.switch.enable` must be enabled for `virtualisation.installBootLoader` to work.
-            Please enable it in your configuration.
+            Either `system.switch.enable` or `system.switch.enableNg` must be enabled for `virtualisation.installBootLoader` to work.
+            Please enable one in your configuration.
           '';
         }
       ];
