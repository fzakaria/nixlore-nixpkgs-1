From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libtorrent-rasterbar-1_2_x: partial fix and update error message
Date: Thu, 11 Jul 2024 00:12:05 +0000
Message-ID: <326219.patch.925edca3b12f@nixpkgs.nixlore.dev>
In-Reply-To: <326219@nixpkgs.nixlore.dev>
References: <326219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326219/commits/925edca3b12fbf091ed097a30540e901fb53f80e
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtorrent-rasterbar/1.2.nix | 2 +-
 pkgs/top-level/all-packages.nix                         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libtorrent-rasterbar/1.2.nix b/pkgs/development/libraries/libtorrent-rasterbar/1.2.nix
index d1cc52592215..db697b889e6c 100644
--- a/pkgs/development/libraries/libtorrent-rasterbar/1.2.nix
+++ b/pkgs/development/libraries/libtorrent-rasterbar/1.2.nix
@@ -48,7 +48,7 @@ in stdenv.mkDerivation {
     description = "C++ BitTorrent implementation focusing on efficiency and scalability";
     license = licenses.bsd3;
     maintainers = [ ];
-    broken = true; # ModuleNotFoundError: No module named 'distutils'
     platforms = platforms.unix;
+    broken = true; # At 2024-07-10. Errors as: ‘PyUnicode_AS_DATA’ was not declared in this scope
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1df710a06c01..484a2fae7c2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22632,7 +22632,7 @@ with pkgs;
 
   libtorrent-rasterbar-1_2_x = callPackage ../development/libraries/libtorrent-rasterbar/1.2.nix {
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
-    python = python3;
+    python = python3Packages.python.withPackages (p: [ p.setuptools ]);
   };
 
   libtorrent-rasterbar = libtorrent-rasterbar-2_0_x;
