From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eris-go: 20240128 -> 20240826
Date: Tue, 27 Aug 2024 05:01:25 +0000
Message-ID: <337633.patch.ab94ce693cf9@nixpkgs.nixlore.dev>
In-Reply-To: <337633@nixpkgs.nixlore.dev>
References: <337633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337633/commits/ab94ce693cf9585074c264cb59afa436576e32c6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 780a7d3fe0162bdd6fc996844189bd6ee536f26b)
---
 pkgs/by-name/er/eris-go/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/er/eris-go/package.nix b/pkgs/by-name/er/eris-go/package.nix
index 5823756e301d..7787f345c31e 100644
--- a/pkgs/by-name/er/eris-go/package.nix
+++ b/pkgs/by-name/er/eris-go/package.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, buildGoModule, fetchFromGitea, mandoc, tup, nixosTests }:
+{ lib, stdenv, buildGoModule, fetchFromGitea, nixosTests }:
 
 buildGoModule rec {
   pname = "eris-go";
-  version = "20240128";
+  version = "20240826";
   outputs = [ "out" "man" ];
 
   src = fetchFromGitea {
@@ -10,18 +10,11 @@ buildGoModule rec {
     owner = "eris";
     repo = "eris-go";
     rev = version;
-    hash = "sha256-mS5PMrp6rBR8ehlpDAZaTQL8vhFSpcztMaQF5zjozxc=";
+    hash = "sha256-qw3HdHtyMuWqwkuGzVzQ8bXnXlJJPDpiYrQZb0lIYj8=";
   };
 
-  vendorHash = "sha256-pA/fz7JpDwdTRFfLDY0M6p9TeBOK68byhy/0Cw53p4M=";
+  vendorHash = "sha256-TnB4BSO2Yb9AtcHgdEgNrFHAQJ7u4IzmhLdcSjbZ7SA=";
 
-  nativeBuildInputs = [ mandoc tup ];
-
-  postConfigure = ''
-    rm -f *.md
-    tupConfigure
-  '';
-  postBuild = "tupBuild";
   postInstall = ''
     install -D *.1.gz -t $man/share/man/man1
   '';
@@ -35,7 +28,6 @@ buildGoModule rec {
     homepage = "https://codeberg.org/eris/eris-go";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ ehmry ];
-    broken = stdenv.isDarwin;
     mainProgram = "eris-go";
   };
 }
