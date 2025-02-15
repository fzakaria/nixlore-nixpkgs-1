From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] man-pages: provide update script
Date: Sat, 15 Feb 2025 18:47:22 +0000
Message-ID: <382390.patch.5aad5c6d28ce@nixpkgs.nixlore.dev>
In-Reply-To: <382390@nixpkgs.nixlore.dev>
References: <382390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382390/commits/5aad5c6d28ce9133159c249c86a50433255daff7
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/man-pages/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
index f7910b6e0c04..e200c071b97f 100644
--- a/pkgs/by-name/ma/man-pages/package.nix
+++ b/pkgs/by-name/ma/man-pages/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  directoryListingUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,6 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
   '';
 
+  passthru.updateScript = directoryListingUpdater {
+    url = "https://www.kernel.org/pub/linux/docs/man-pages/";
+  };
+
   meta = {
     description = "Linux development manual pages";
     homepage = "https://www.kernel.org/doc/man-pages/";
