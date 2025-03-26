From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix: add nix team as maintainers for nix
Date: Wed, 26 Mar 2025 08:20:19 +0000
Message-ID: <393331.patch.2681649b3e74@nixpkgs.nixlore.dev>
In-Reply-To: <393331@nixpkgs.nixlore.dev>
References: <393331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393331/commits/2681649b3e74cb835148b280a4ecc3c8b27e1d25
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                    | 7 +++++--
 pkgs/tools/package-management/nix/common.nix | 2 +-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 61a40c13ac3b..196120190c5c 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -816,11 +816,14 @@ with lib.maintainers;
     shortName = "Mercury Employees";
   };
 
+  # same as https://github.com/orgs/NixOS/teams/nix-team
   nix = {
     members = [
       eelco
-      grahamc
-      pierron
+      mic92
+      tomberek
+      roberth
+      ericson2314
     ];
     scope = "Maintain the Nix package manager.";
     shortName = "Nix/nix-cli ecosystem";
diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index bfecf16919dc..e3273381633a 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -5,7 +5,7 @@
 , hash ? null
 , src ? fetchFromGitHub { owner = "NixOS"; repo = "nix"; rev = version; inherit hash; }
 , patches ? [ ]
-, maintainers ? with lib.maintainers; [ eelco lovesegfault artturin ]
+, maintainers ? lib.teams.nix.members ++ [ lib.maintainers.lovesegfault lib.maintainers.artturin ]
 , self_attribute_name
 }@args:
 assert (hash == null) -> (src != null);
