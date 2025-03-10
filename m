From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gdmd: use replaceVars intead of substituteAll
Date: Mon, 10 Mar 2025 17:09:10 +0000
Message-ID: <388753.patch.15c5832faf3b@nixpkgs.nixlore.dev>
In-Reply-To: <388753@nixpkgs.nixlore.dev>
References: <388753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388753/commits/15c5832faf3b8b8cab134ddce837bde9309acbb4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdmd/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gd/gdmd/package.nix b/pkgs/by-name/gd/gdmd/package.nix
index 6f98c8a491c8..74bd4799809b 100644
--- a/pkgs/by-name/gd/gdmd/package.nix
+++ b/pkgs/by-name/gd/gdmd/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  substituteAll,
+  replaceVars,
   gdc,
   perl,
 }:
@@ -18,8 +18,7 @@ stdenvNoCC.mkDerivation {
   };
 
   patches = [
-    (substituteAll {
-      src = ./0001-gdc-store-path.diff;
+    (replaceVars ./0001-gdc-store-path.diff {
       gdc_dir = "${gdc}/bin";
     })
   ];
