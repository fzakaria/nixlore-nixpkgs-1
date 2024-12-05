From: "Daniel S. Smetana" <daniel.smetana@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] canon-cups-ufr2: fix color printing issues
Date: Thu, 05 Dec 2024 16:59:46 +0000
Message-ID: <362129.patch.36b5748513ca@nixpkgs.nixlore.dev>
In-Reply-To: <362129@nixpkgs.nixlore.dev>
References: <362129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362129/commits/36b5748513cab3bcd99813eecfcf406388d0de6a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit resolves https://github.com/NixOS/nixpkgs/issues/310013 by
adding the required `libjpeg` and `libgcrypt` libraries. It sets
`dontPatchELF = true` to prevent `patchelf --shrink-rpath` from removing
these libraries from the `RPATH`. This is necessary because the driver
binaries use `dlopen` to load the libraries at runtime instead of
specifying them in `DT_NEEDED`, which causes `dlopen` to be unable to
find them when `patchelf --shrink-rpath` is called.

(cherry picked from commit 3ce3d5b24093459af9ed1e9257e550fef224b6b9)
---
 pkgs/by-name/ca/canon-cups-ufr2/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/canon-cups-ufr2/package.nix b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
index fa8bbafa5ac2..9f34deeeff94 100644
--- a/pkgs/by-name/ca/canon-cups-ufr2/package.nix
+++ b/pkgs/by-name/ca/canon-cups-ufr2/package.nix
@@ -8,6 +8,8 @@
 , makeWrapper
 , cups
 , jbigkit
+, libjpeg
+, libgcrypt
 , glib
 , gtk3
 , gdk-pixbuf
@@ -41,13 +43,16 @@ let
     hash = "sha256-JQAe/avYG+9TAsH26UGai6u8/upRXwZrGBc/hd4jZe8=";
   };
 
-  buildInputs = [ cups zlib jbigkit glib gtk3 libxml2 gdk-pixbuf pango cairo atk ];
+  buildInputs = [ cups zlib jbigkit libjpeg libgcrypt glib gtk3 libxml2 gdk-pixbuf pango cairo atk ];
 in
 stdenv.mkDerivation rec {
   pname = "canon-cups-ufr2";
   inherit version;
   src = src_canon;
 
+  # we can't let patchelf remove unnecessary RPATHs because the driver uses dlopen to load libjpeg and libgcrypt
+  dontPatchELF = true;
+
   postUnpack = ''
     (
       cd $sourceRoot
