From: "Owen Shepherd" <owen@owen.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c3c: fix source hash
Date: Mon, 12 Aug 2024 21:50:52 +0000
Message-ID: <334245.patch.713b076c47ee@nixpkgs.nixlore.dev>
In-Reply-To: <334245@nixpkgs.nixlore.dev>
References: <334245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334245/commits/713b076c47eecc026d631d8c5937df07d7c03575
X-GitHub-Login: 414owen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 842a15bf096f, c3c was updated to version 0.6.1, but the source hash
wasn't changed, the upshot of which seems to be that users with access
to a cache get the old version, and users that don't get sha
mismatches.
---
 pkgs/development/compilers/c3c/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
index cbaac08ba6c8..6187b75cc874 100644
--- a/pkgs/development/compilers/c3c/default.nix
+++ b/pkgs/development/compilers/c3c/default.nix
@@ -19,7 +19,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     owner = "c3lang";
     repo = "c3c";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-iOljE1BRVc92NJZj+nr1G6KkBTCwJEUOadXHUDNoPGk=";
+    hash = "sha256-PKeQOVByNvhUq7QBhnNsl3LfR48MWhRC2rhiD58fVHY=";
   };
 
   postPatch = ''
