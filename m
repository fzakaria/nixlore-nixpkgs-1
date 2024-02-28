From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] zfs_*: Avoid failing pkgs/by-name migration check
Date: Wed, 28 Feb 2024 00:31:14 +0000
Message-ID: <291951.patch.29a1b11f916e@nixpkgs.nixlore.dev>
In-Reply-To: <291951@nixpkgs.nixlore.dev>
References: <291951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291951/commits/29a1b11f916e5994f7ad23039ae21945df99247c
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/NixOS/nixpkgs/pull/292214
---
 pkgs/top-level/all-packages.nix | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b292d5952e9d..16ed76753c96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28726,15 +28726,21 @@ with pkgs;
 
   zenmonitor = callPackage ../os-specific/linux/zenmonitor { };
 
-  zfs_2_1 = callPackage ../os-specific/linux/zfs/2_1.nix {
-    configFile = "user";
-  };
-  zfs_2_2 = callPackage ../os-specific/linux/zfs/2_2.nix {
-    configFile = "user";
-  };
-  zfs_unstable = callPackage ../os-specific/linux/zfs/unstable.nix {
-    configFile = "user";
-  };
+  inherit
+    ({
+      zfs_2_1 = callPackage ../os-specific/linux/zfs/2_1.nix {
+        configFile = "user";
+      };
+      zfs_2_2 = callPackage ../os-specific/linux/zfs/2_2.nix {
+        configFile = "user";
+      };
+      zfs_unstable = callPackage ../os-specific/linux/zfs/unstable.nix {
+        configFile = "user";
+      };
+    })
+    zfs_2_1
+    zfs_2_2
+    zfs_unstable;
   zfs = zfs_2_2;
 
   ### DATA
