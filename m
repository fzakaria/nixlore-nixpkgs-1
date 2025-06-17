From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rPackages.proj4: remove substitution
Date: Tue, 17 Jun 2025 15:16:41 +0000
Message-ID: <417578.patch.7fe54ed9e739@nixpkgs.nixlore.dev>
In-Reply-To: <417578@nixpkgs.nixlore.dev>
References: <417578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417578/commits/7fe54ed9e7393c3aed398277a64ee9ea5ef13d83
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7816d8f18d7c..c2532f197e4a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2580,13 +2580,6 @@ let
       '';
     });
 
-    proj4 = old.proj4.overrideAttrs (attrs: {
-      preConfigure = ''
-        substituteInPlace configure \
-          --replace "-lsqlite3" "-L${lib.makeLibraryPath [ pkgs.sqlite ]} -lsqlite3"
-      '';
-    });
-
     rrd = old.rrd.overrideAttrs (attrs: {
       preConfigure = ''
         patchShebangs configure
