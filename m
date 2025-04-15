From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archipelago: Clean up top-level and encapsulate package
Date: Tue, 15 Apr 2025 13:33:30 +0000
Message-ID: <398863.patch.36fa4ddf01d5@nixpkgs.nixlore.dev>
In-Reply-To: <398863@nixpkgs.nixlore.dev>
References: <398863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398863/commits/36fa4ddf01d5c7ea3b48c522ce4bf78d63e46c8f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix nixpkgs-vet error
---
 pkgs/by-name/ar/archipelago/package.nix | 1 +
 pkgs/top-level/all-packages.nix         | 4 ----
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
index 4140936fc5e7..78e8a0a20387 100644
--- a/pkgs/by-name/ar/archipelago/package.nix
+++ b/pkgs/by-name/ar/archipelago/package.nix
@@ -23,6 +23,7 @@ appimageTools.wrapType2 {
       pkgs.xsel
       pkgs.xclip
       pkgs.mtdev
+      pkgs.jdk17
     ]
     ++ extraPackages;
   extraInstallCommands = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b03ffcc2e61f..b465c1f12c3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -278,10 +278,6 @@ with pkgs;
   # many more scenarios than just opengl now.
   aocd = with python3Packages; toPythonApplication aocd;
 
-  archipelago-minecraft = callPackage ../by-name/ar/archipelago/package.nix {
-    extraPackages = [ jdk17 ];
-  };
-
   cve = with python3Packages; toPythonApplication cvelib;
 
   apko = callPackage ../development/tools/apko {
