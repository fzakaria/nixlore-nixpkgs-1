From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-containers: inherit {base,extra}Modules
Date: Wed, 16 Oct 2024 23:46:52 +0000
Message-ID: <349163.patch.5032250e2363@nixpkgs.nixlore.dev>
In-Reply-To: <349163@nixpkgs.nixlore.dev>
References: <349163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349163/commits/5032250e2363dbe947f6bdea697f74c3e7e7457d
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 812d22d773e1..3918efc59276 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }@host:
+{ config, lib, pkgs, noUserModules, ... }@host:
 
 with lib;
 
@@ -494,7 +494,7 @@ in
               '';
               type = lib.mkOptionType {
                 name = "Toplevel NixOS config";
-                merge = loc: defs: (import "${toString config.nixpkgs}/nixos/lib/eval-config.nix" {
+                merge = loc: defs: (noUserModules.extendModules {
                   modules =
                     let
                       extraConfig = { options, ... }: {
