From: "Marti Serra" <marti.serra@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fixed tribler
Date: Sat, 22 Feb 2025 10:18:07 +0000
Message-ID: <384197.patch.825484bf1001@nixpkgs.nixlore.dev>
In-Reply-To: <384197@nixpkgs.nixlore.dev>
References: <384197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384197/commits/825484bf100120ae07e64432700017b3e3d9fa94
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tribler/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
index 3d30b91cfcc2..0ff1b90b8f60 100644
--- a/pkgs/by-name/tr/tribler/package.nix
+++ b/pkgs/by-name/tr/tribler/package.nix
@@ -8,11 +8,16 @@
   libtorrent-rasterbar-1_2_x,
   qt5,
   nix-update-script,
+  boost186,
 }:
 
 let
-  # libtorrent-rasterbar-1_2_x requires python311
-  python3 = python311;
+  # libtorrent-rasterbar-1_2_x requires python311 and boost 1.86
+  python3 = python311.override {
+    packageOverrides = final: prev: {
+      boost = boost186;
+    };
+  };
   libtorrent = (python3.pkgs.toPythonModule (libtorrent-rasterbar-1_2_x)).python;
 in
 stdenv.mkDerivation (finalAttrs: {
