From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] fetchZip: add repack option
Date: Wed, 21 Feb 2024 02:12:42 +0000
Message-ID: <290338.patch.635356253a4d@nixpkgs.nixlore.dev>
In-Reply-To: <290338@nixpkgs.nixlore.dev>
References: <290338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290338/commits/635356253a4d4521ca1bd0735e03eac61411181d
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchzip/default.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index dd04ccb6e093..582839f4f793 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -21,6 +21,13 @@
 # an appropriate unpacking tool.
 , extension ? null
 
+# Optionally recompress the output (deterministically)
+# This is slow and only intended for the rare case where it exceeds
+# hydra's very sensible 3GB output size limit (at the time of writing)
+# Note: requires renaming `name` to something ending in `.tar.gz`
+# otherwise mkDerivation won't attempt to decompress it
+, repack ? false
+
 # the rest are given to fetchurl as is
 , ... } @ args:
 
@@ -70,8 +77,17 @@ fetchurl ({
     '') + ''
       ${postFetch}
       ${extraPostFetch}
+    '' + (if (repack == true) then ''
+      echo "repacking into $name"
+      mkdir -p $TMPDIR/repack
+      mv $out/* $TMPDIR/repack/.
+      rm -rf $out
+      tar --create --file "$TMPDIR/repacked.tar.gz" --use-compress-program='gzip --no-name' \
+        --sort=name --mode='a+rw' --mtime='1970-01-01' -C "$TMPDIR" repack
+      mv $TMPDIR/repacked.tar.gz $out
+    '' else "") + ''
       chmod 755 "$out"
     '';
     # ^ Remove non-owner write permissions
     # Fixes https://github.com/NixOS/nixpkgs/issues/38649
-} // removeAttrs args [ "stripRoot" "extraPostFetch" "postFetch" "extension" "nativeBuildInputs" ])
+} // removeAttrs args [ "stripRoot" "extraPostFetch" "postFetch" "extension" "nativeBuildInputs" "repack" ])
