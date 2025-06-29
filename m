From: =?utf-8?q?Alexander_Aleksandrovi=C4=8D_Klimov?= <a@kli.mov>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Don't include efivar and efibootmgr if hostPlatform.is32bit
Date: Sun, 29 Jun 2025 10:50:38 +0000
Message-ID: <420959.patch.2f181236fb40@nixpkgs.nixlore.dev>
In-Reply-To: <420959@nixpkgs.nixlore.dev>
References: <420959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420959/commits/2f181236fb40c0eccf39422892e4e00bcc86e2a6
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows building i686 ISOs.
---
 nixos/modules/profiles/base.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index fffc53c8e551..cfb589bc6ce9 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -15,8 +15,6 @@
     pkgs.w3m-nographics # needed for the manual anyway
     pkgs.testdisk # useful for repairing boot problems
     pkgs.ms-sys # for writing Microsoft boot sectors / MBRs
-    pkgs.efibootmgr
-    pkgs.efivar
     pkgs.parted
     pkgs.gptfdisk
     pkgs.ddrescue
@@ -48,7 +46,17 @@
 
     # Some utilities
     pkgs.jq
-  ];
+  ]
+  ++ (
+    # See https://github.com/NixOS/nixpkgs/issues/388309
+    if pkgs.stdenv.hostPlatform.is32bit then
+      [ ]
+    else
+      [
+        pkgs.efibootmgr
+        pkgs.efivar
+      ]
+  );
 
   # Include support for various filesystems and tools to create / manipulate them.
   boot.supportedFilesystems = lib.mkMerge [
