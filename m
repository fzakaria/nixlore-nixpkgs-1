From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] rPackages.SharedObject: fix build
Date: Tue, 04 Mar 2025 23:01:32 +0000
Message-ID: <387129.patch.6b9f15e4b3e3@nixpkgs.nixlore.dev>
In-Reply-To: <387129@nixpkgs.nixlore.dev>
References: <387129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387129/commits/6b9f15e4b3e3d2ba9233847f173ee5725a8542bb
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove backport patches
---
 pkgs/development/r-modules/default.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 615ddf5e866c..4a33fa79b441 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1834,20 +1834,6 @@ let
       postPatch = "patchShebangs configure";
     });
 
-    SharedObject = old.SharedObject.overrideAttrs (attrs: {
-      # backport PR resolving build issues: https://github.com/Jiefei-Wang/SharedObject/pull/17
-      patches = let inherit (pkgs) fetchpatch; in [
-        (fetchpatch {
-          url = "https://github.com/Jiefei-Wang/SharedObject/pull/17/commits/50c4b2964649d7f5a14d843bd7089ab62650fcd3.patch";
-          sha256 = "sha256-zn535IeOYRvyQ2yxgoGEq2wccrl9xdu9nREmy7sV+PQ=";
-        })
-        (fetchpatch {
-          url = "https://github.com/Jiefei-Wang/SharedObject/pull/17/commits/bf096a39858e9210cbe246d4b136905d4cfbfaf4.patch";
-          sha256 = "sha256-Z+BZOkFnLgIBiVuPsAHp7bMXzADcvuHV4hILdmLvd+k=";
-        })
-      ];
-    });
-
     httr2 = old.httr2.overrideAttrs (attrs: {
       preConfigure = "patchShebangs configure";
     });
