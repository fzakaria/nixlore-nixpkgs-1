From: "Martin Wimpress" <martin@wimpress.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: add cjson to obs-studio so RIST support is enabled
Date: Tue, 09 Apr 2024 12:59:40 +0000
Message-ID: <302830.patch.43b9f6bd7033@nixpkgs.nixlore.dev>
In-Reply-To: <302830@nixpkgs.nixlore.dev>
References: <302830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302830/commits/43b9f6bd7033444ae0a58bc839d9e35e91c8aace
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 3df52d08684d..e3be8736bad3 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -54,6 +54,7 @@
 , libvpl
 , qrcodegencpp
 , nix-update-script
+, cjson
 }:
 
 let
@@ -124,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     libdatachannel
     libvpl
     qrcodegencpp
+    cjson
   ]
   ++ optionals scriptingSupport [ luajit python3 ]
   ++ optional alsaSupport alsa-lib
