From: "Danila Danko" <br4ch1st0chr0n3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] refactor: simplify overriding submodule name
Date: Thu, 07 Mar 2024 09:36:28 +0000
Message-ID: <294015.patch.d04dd01c4174@nixpkgs.nixlore.dev>
In-Reply-To: <294015@nixpkgs.nixlore.dev>
References: <294015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294015/commits/d04dd01c417463c7701ee3cc5dd228cae825bf06
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 12bf18633e3a..4bc3d04a0dce 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -731,6 +731,7 @@ rec {
       { modules
       , specialArgs ? {}
       , shorthandOnlyDefinesConfig ? false
+      , name ? "submodule"
       , description ? null
       , class ? null
       }@attrs:
@@ -766,9 +767,6 @@ rec {
         };
 
         freeformType = base._module.freeformType;
-
-        name = "submodule";
-
       in
       mkOptionType {
         inherit name;
