From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libtorrent-rasterbar-2_0_x: fix build
Date: Thu, 11 Jul 2024 00:12:04 +0000
Message-ID: <326219.patch.4e501e133435@nixpkgs.nixlore.dev>
In-Reply-To: <326219@nixpkgs.nixlore.dev>
References: <326219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326219/commits/4e501e1334351807c066d0a73cbde9fea67065e9
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b08a863961ba..1df710a06c01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22627,7 +22627,7 @@ with pkgs;
 
   libtorrent-rasterbar-2_0_x = callPackage ../development/libraries/libtorrent-rasterbar {
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
-    python = python3;
+    python = python3Packages.python.withPackages (p: [ p.setuptools ]);
   };
 
   libtorrent-rasterbar-1_2_x = callPackage ../development/libraries/libtorrent-rasterbar/1.2.nix {
