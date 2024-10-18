From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildGoModule: remove goPackagePath warning
Date: Fri, 18 Oct 2024 08:06:34 +0000
Message-ID: <349478.patch.41d71362538e@nixpkgs.nixlore.dev>
In-Reply-To: <349478@nixpkgs.nixlore.dev>
References: <349478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349478/commits/41d71362538e39fcea05d3b6a431a597263dba76
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As buildGoPackage was removed, it is unlikely for attributes of
buildGoModule to get mixed up with those of buildGoPackage.

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/build-support/go/module.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 3a3ae71de508..993e18bd9fcc 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -46,9 +46,6 @@
   # Meta data for the final derivation.
 , meta ? { }
 
-  # Not needed with `buildGoModule`.
-, goPackagePath ? ""
-
   # Go linker flags.
 , ldflags ? [ ]
   # Go build flags.
@@ -61,8 +58,6 @@
 , ...
 }@args':
 
-assert goPackagePath != "" -> throw "`goPackagePath` is not needed with `buildGoModule`";
-
 let
   args = removeAttrs args' [ "overrideModAttrs" "vendorSha256" ];
 
