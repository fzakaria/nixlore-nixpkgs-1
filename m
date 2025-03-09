From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] macopix: 1.7.4 -> 3.4.0
Date: Sun, 09 Mar 2025 23:35:32 +0000
Message-ID: <388566.patch.8f2290ef1cdd@nixpkgs.nixlore.dev>
In-Reply-To: <388566@nixpkgs.nixlore.dev>
References: <388566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388566/commits/8f2290ef1cdd05522258c5c5993109a9de70f5a9
X-GitHub-Login: petrzjunior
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
index 9a51c9f0a0da..bfc6196f1ad6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16266,7 +16266,7 @@ with pkgs;
   };
 
   macopix = callPackage ../games/macopix {
-    gtk = gtk2;
+    gtk = gtk3;
   };
 
   maptool = callPackage ../games/maptool {
