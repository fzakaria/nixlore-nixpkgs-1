From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mycorrhiza: Add darwin platform
Date: Sat, 10 May 2025 08:49:41 +0000
Message-ID: <405826.patch.a838ee7a48c2@nixpkgs.nixlore.dev>
In-Reply-To: <405826@nixpkgs.nixlore.dev>
References: <405826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405826/commits/a838ee7a48c291359794dc09874103e6c7d59cd9
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mycorrhiza/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mycorrhiza/package.nix b/pkgs/by-name/my/mycorrhiza/package.nix
index 9ffd22c450e6..56196d09e8db 100644
--- a/pkgs/by-name/my/mycorrhiza/package.nix
+++ b/pkgs/by-name/my/mycorrhiza/package.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   fetchFromGitHub,
   buildGoModule,
@@ -34,7 +33,7 @@ buildGoModule rec {
     homepage = "https://github.com/bouncepaw/mycorrhiza";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ chekoopa ];
-    platforms = platforms.linux;
+    platforms = with platforms; linux ++ darwin;
     mainProgram = "mycorrhiza";
   };
 }
