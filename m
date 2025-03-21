From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapper: add experimental support for bcachefs (#391506).
Date: Fri, 21 Mar 2025 15:32:01 +0000
Message-ID: <391885.patch.109e366bf644@nixpkgs.nixlore.dev>
In-Reply-To: <391885@nixpkgs.nixlore.dev>
References: <391885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391885/commits/109e366bf6441356bc893f0820c3df0e394d4380
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/snapper.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index 16e9b122741c..7a0c291dbfb0 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -55,10 +55,15 @@ let
     };
 
     FSTYPE = lib.mkOption {
-      type = lib.types.enum [ "btrfs" ];
+      type = lib.types.enum [
+        "btrfs"
+        "bcachefs"
+      ];
       default = "btrfs";
       description = ''
         Filesystem type. Only btrfs is stable and tested.
+
+        bcachefs support is experimental.
       '';
     };
 
