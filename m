From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] macopix: 1.7.4 -> 3.4.0
Date: Thu, 13 Mar 2025 03:19:12 +0000
Message-ID: <389421.patch.b077c95e48cc@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/b077c95e48ccfc8df71be9fbb6808a5162f063bf
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/macopix/default.nix  | 6 ++++--
 pkgs/top-level/all-packages.nix | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/macopix/default.nix b/pkgs/games/macopix/default.nix
index 8820137b5a2f..06ba50a18583 100644
--- a/pkgs/games/macopix/default.nix
+++ b/pkgs/games/macopix/default.nix
@@ -11,9 +11,11 @@ stdenv.mkDerivation rec {
   pname = "macopix";
   version = "1.7.4";
 
+  # GitHub does not contain tags
+  # https://github.com/chimari/MaCoPiX/issues/6
   src = fetchurl {
-    url = "http://rosegray.sakura.ne.jp/macopix/macopix-${version}.tar.bz2";
-    sha256 = "0sgnr0wrw3hglcnsyvipll7icfv69ssmyw584zfhk1rgramlkzyb";
+    url = "http://rosegray.sakura.ne.jp/macopix/macopix-${version}.tar.gz";
+    hash = "sha256-1AjqdPPCc9UQWqLdWlA+Va+MmvKL8dAIfJURPifN7RI=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3cb107527c71..6077c3da6892 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16251,7 +16251,7 @@ with pkgs;
   };
 
   macopix = callPackage ../games/macopix {
-    gtk = gtk2;
+    gtk = gtk3;
   };
 
   maptool = callPackage ../games/maptool {
