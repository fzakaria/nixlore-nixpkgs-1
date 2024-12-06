From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filesystems: assert that the device and label options are consistent
Date: Fri, 06 Dec 2024 16:16:05 +0000
Message-ID: <362481.patch.b6dbf6deed81@nixpkgs.nixlore.dev>
In-Reply-To: <362481@nixpkgs.nixlore.dev>
References: <362481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362481/commits/b6dbf6deed81ee4e2bb75d355ec480f9adb5240a
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index b7d18dfe4173..cb9884aaf29f 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -138,7 +138,7 @@ let
 
     };
 
-    config.device = lib.mkIf (config.label != null) "/dev/disk/by-label/${escape config.label}";
+    config.device = lib.mkIf (config.label != null) (lib.mkDefault "/dev/disk/by-label/${escape config.label}");
 
     config.options = let
       inInitrd = utils.fsNeededForBoot config;
@@ -354,7 +354,15 @@ in
           options.
         '';
       }
-    ];
+    ] ++ lib.map (fs: {
+      assertion = fs.label != null -> fs.device == "/dev/disk/by-label/${escape fs.label}";
+      message = ''
+        The filesystem with mount point ${fs.mountPoint} has its label and device set to inconsistent values:
+          label: ${toString fs.label}
+          device: ${toString fs.device}
+        'filesystems.<name>.label' and 'filesystems.<name>.device' are mutually exclusive. Please set only one.
+      '';
+    }) fileSystems;
 
     # Export for use in other modules
     system.build.fileSystems = fileSystems;
