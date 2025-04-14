From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype: Remove pointless update script from main package
Date: Mon, 14 Apr 2025 17:06:00 +0000
Message-ID: <398618.patch.1d8647a28ca6@nixpkgs.nixlore.dev>
In-Reply-To: <398618@nixpkgs.nixlore.dev>
References: <398618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398618/commits/1d8647a28ca62dce9489be5651eb49add0f80935
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anytype cannot be updated separately from its dependencies which need to
 be updated together with the main package. Therefore, it is pointless
 to keep the update script in the main package.
---
 pkgs/by-name/an/anytype/package.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index d6a5bea3143e..8eaa69f542e8 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  runCommand,
   fetchFromGitHub,
   buildNpmPackage,
   pkg-config,
@@ -10,7 +9,6 @@
   makeDesktopItem,
   copyDesktopItems,
   commandLineArgs ? "",
-  nix-update-script,
 }:
 
 let
@@ -113,17 +111,6 @@ buildNpmPackage {
     })
   ];
 
-  passthru.updateScript = nix-update-script {
-    # Prevent updating to versions with '-' in them.
-    # Necessary since Anytype uses Electron-based 'MAJOR.MINOR.PATCH(-{alpha,beta})?' versioning scheme where each
-    #  {alpha,beta} version increases the PATCH version, releasing a new full release version in GitHub instead of a
-    #  pre-release version.
-    extraArgs = [
-      "--version-regex"
-      "[^-]*"
-    ];
-  };
-
   meta = {
     inherit description;
     homepage = "https://anytype.io/";
