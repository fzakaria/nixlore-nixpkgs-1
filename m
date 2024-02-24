From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchZip: add repack option
Date: Sat, 24 Feb 2024 15:39:10 +0000
Message-ID: <291178.patch.61f492c33a41@nixpkgs.nixlore.dev>
In-Reply-To: <291178@nixpkgs.nixlore.dev>
References: <291178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291178/commits/61f492c33a41d086e154e7341c6907911e9f0f29
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchzip/default.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index dd04ccb6e093..3ba1b6b3799a 100644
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
+    '' + lib.optionalString repack ''
+      echo "repacking into $name"
+      mkdir -p $TMPDIR/repack
+      mv $out/* $TMPDIR/repack/.
+      rm -rf $out
+      tar --create --file "$TMPDIR/repacked.tar.gz" --use-compress-program='gzip --no-name' \
+        --sort=name --mode='a+rw' --mtime='1970-01-01' -C "$TMPDIR" repack
+      mv $TMPDIR/repacked.tar.gz $out
+    '' + ''
       chmod 755 "$out"
     '';
     # ^ Remove non-owner write permissions
     # Fixes https://github.com/NixOS/nixpkgs/issues/38649
-} // removeAttrs args [ "stripRoot" "extraPostFetch" "postFetch" "extension" "nativeBuildInputs" ])
+} // removeAttrs args [ "stripRoot" "extraPostFetch" "postFetch" "extension" "nativeBuildInputs" "repack" ])
