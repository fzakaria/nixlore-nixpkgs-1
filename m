From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] broot: clean up buildInputs
Date: Sat, 07 Dec 2024 15:06:51 +0000
Message-ID: <362840.patch.88da2e2756a2@nixpkgs.nixlore.dev>
In-Reply-To: <362840@nixpkgs.nixlore.dev>
References: <362840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362840/commits/88da2e2756a267097e7806e3fb048cdab5a77f0b
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libxcb is no longer a dependency, according to the latest Cargo.lock, xcb-sys been replaced with x11rb
---
 pkgs/tools/misc/broot/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/broot/default.nix b/pkgs/tools/misc/broot/default.nix
index 95d77405d6e4..c1c705a7d40b 100644
--- a/pkgs/tools/misc/broot/default.nix
+++ b/pkgs/tools/misc/broot/default.nix
@@ -7,7 +7,6 @@
 , pkg-config
 , libgit2
 , oniguruma
-, xorg
 , zlib
 , buildPackages
 , withClipboard ? true
@@ -33,10 +32,9 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
+  # TODO: once https://github.com/Canop/broot/issues/956 is released, oniguruma can be removed.
   buildInputs = [ libgit2 oniguruma ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     zlib
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    xorg.libxcb
   ];
 
   buildFeatures = lib.optionals withTrash [ "trash" ] ++ lib.optionals withClipboard [ "clipboard" ];
