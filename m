From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-wallpapers: use wallpaper-compat-hook
Date: Wed, 01 Jan 2025 05:09:33 +0000
Message-ID: <369862.patch.0d459797b78c@nixpkgs.nixlore.dev>
In-Reply-To: <369862@nixpkgs.nixlore.dev>
References: <369862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369862/commits/0d459797b78c4af0da20908e327ebb5f0462a833
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-wallpapers/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix
index 26c64b5f5738..339760e59432 100644
--- a/pkgs/by-name/co/cosmic-wallpapers/package.nix
+++ b/pkgs/by-name/co/cosmic-wallpapers/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  fetchpatch,
+  wallpaper-compat-hook,
   nix-update-script,
 }:
 
@@ -19,12 +19,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-Exrps3DicL/G/g0kbSsCvoFhiJn1k3v8I09GhW7EwNM=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/pop-os/cosmic-wallpapers/pull/2/commits/4d17ebe69335f8ffa80fd1c48baa7f3d3efa4dbe.patch";
-      hash = "sha256-4QRtX5dbN6C/ZKU3pvV7mTT7EDrMWvRCFB4004RMylM=";
-    })
-  ];
+  nativeBuildInputs = [ wallpaper-compat-hook ];
 
   makeFlags = [ "prefix=$(out)" ];
 
