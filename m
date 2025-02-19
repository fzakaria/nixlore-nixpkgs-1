From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/flashprog: Use mkEnableOption instead of mkOption
Date: Wed, 19 Feb 2025 21:23:45 +0000
Message-ID: <383481.patch.fa4e23efc30f@nixpkgs.nixlore.dev>
In-Reply-To: <383481@nixpkgs.nixlore.dev>
References: <383481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383481/commits/fa4e23efc30f4b7ecffc12ecb35141adc66caf29
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove some overhead by using mkEnableOption.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/programs/flashprog.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/programs/flashprog.nix b/nixos/modules/programs/flashprog.nix
index be153c1b6f18..441bcf961a22 100644
--- a/nixos/modules/programs/flashprog.nix
+++ b/nixos/modules/programs/flashprog.nix
@@ -10,14 +10,10 @@ let
 in
 {
   options.programs.flashprog = {
-    enable = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = ''
-        Installs flashprog and configures udev rules for programmers
-        used by flashprog.
-      '';
-    };
+    enable = lib.mkEnableOption ''
+      configuring flashprog udev rules and
+      installing flashprog as system package
+    '';
     package = lib.mkPackageOption pkgs "flashprog" { };
   };
 
