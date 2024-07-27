From: "quatquatt" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nano: add option defaultEditor to automatically set $EDITOR environment variable
Date: Sat, 27 Jul 2024 05:39:39 +0000
Message-ID: <330325.patch.fec4819fd37d@nixpkgs.nixlore.dev>
In-Reply-To: <330325@nixpkgs.nixlore.dev>
References: <330325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330325/commits/fec4819fd37d21c9fa7008c46dab635a20ffe65c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix missing lib attribute
---
 nixos/modules/programs/nano.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
index 10fa2a0dfbcd..5658e55a67b0 100644
--- a/nixos/modules/programs/nano.nix
+++ b/nixos/modules/programs/nano.nix
@@ -32,6 +32,12 @@ in
         default = true;
         description = "Whether to enable syntax highlight for various languages.";
       };
+
+      defaultEditor = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether to make nano the default editor using the EDITOR environment variable.";
+      };
     };
   };
 
@@ -42,6 +48,7 @@ in
         include "${cfg.package}/share/nano/*.nanorc"
         include "${cfg.package}/share/nano/extra/*.nanorc"
       '') + cfg.nanorc;
+      variables.EDITOR = lib.mkIf cfg.defaultEditor (lib.mkOverride 900 "nano");
       systemPackages = [ cfg.package ];
     };
   };
