From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] f2: enable checks
Date: Sat, 17 May 2025 18:37:07 +0000
Message-ID: <408089.patch.3662e580ac15@nixpkgs.nixlore.dev>
In-Reply-To: <408089@nixpkgs.nixlore.dev>
References: <408089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408089/commits/3662e580ac1542144ed66d06bee56840f58b2e83
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f2/f2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/f2/f2/package.nix b/pkgs/by-name/f2/f2/package.nix
index b889ad542f39..52942fe78fd3 100644
--- a/pkgs/by-name/f2/f2/package.nix
+++ b/pkgs/by-name/f2/f2/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  exiftool,
   nix-update-script,
 }:
 
@@ -24,8 +25,7 @@ buildGoModule (finalAttrs: {
     "-X=github.com/ayoisaiah/f2/v2/app.VersionString=${finalAttrs.version}"
   ];
 
-  # has no tests
-  doCheck = false;
+  nativeCheckInputs = [ exiftool ];
 
   passthru.updateScript = nix-update-script { };
 
