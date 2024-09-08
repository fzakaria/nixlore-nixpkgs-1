From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] nixos/specialisation: add isSpecialisation option to know if we're a specialisation
Date: Sun, 08 Sep 2024 05:30:12 +0000
Message-ID: <340445.patch.7771e0b9438e@nixpkgs.nixlore.dev>
In-Reply-To: <340445@nixpkgs.nixlore.dev>
References: <340445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340445/commits/7771e0b9438e78b0e47574d1d09d9ec9fd5898e5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/no-clone.nix       | 1 +
 nixos/modules/system/activation/specialisation.nix | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/nixos/modules/system/activation/no-clone.nix b/nixos/modules/system/activation/no-clone.nix
index 912420347dc0..32ff54688bd9 100644
--- a/nixos/modules/system/activation/no-clone.nix
+++ b/nixos/modules/system/activation/no-clone.nix
@@ -5,4 +5,5 @@ with lib;
 {
   boot.loader.grub.device = mkOverride 0 "nodev";
   specialisation = mkOverride 0 {};
+  isSpecialisation = mkOverride 0 true;
 }
diff --git a/nixos/modules/system/activation/specialisation.nix b/nixos/modules/system/activation/specialisation.nix
index fdab287802fa..41491b67ff03 100644
--- a/nixos/modules/system/activation/specialisation.nix
+++ b/nixos/modules/system/activation/specialisation.nix
@@ -23,6 +23,12 @@ let
 in
 {
   options = {
+    isSpecialisation = mkOption {
+      type = lib.types.bool;
+      internal = true;
+      default = false;
+      description = "Whether this system is a specialisation of another.";
+    };
 
     specialisation = mkOption {
       default = { };
