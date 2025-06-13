From: "Jessie Ross" <j@scjr.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] command-not-found: Disable by default
Date: Fri, 13 Jun 2025 11:23:51 +0000
Message-ID: <416425.patch.4241fb5eaeb3@nixpkgs.nixlore.dev>
In-Reply-To: <416425@nixpkgs.nixlore.dev>
References: <416425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416425/commits/4241fb5eaeb33e8a673a547d1eb1bb2d3fc7d34f
X-GitHub-Login: jessie-ross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tool is broken for users that use flakes and not nix-channels, and
fails silently so few would be aware.
---
 nixos/modules/programs/command-not-found/command-not-found.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
index 47c5e0de3f8b..a102c43cd57b 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.nix
+++ b/nixos/modules/programs/command-not-found/command-not-found.nix
@@ -33,7 +33,7 @@ in
 
     enable = lib.mkOption {
       type = lib.types.bool;
-      default = true;
+      default = false;
       description = ''
         Whether interactive shells should show which Nix package (if
         any) provides a missing command.
