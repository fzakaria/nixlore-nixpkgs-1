From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: ignore empty 'paths' derivations containing an empty file
Date: Sun, 07 Jul 2024 00:09:32 +0000
Message-ID: <325140.patch.9f3e28853def@nixpkgs.nixlore.dev>
In-Reply-To: <325140@nixpkgs.nixlore.dev>
References: <325140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325140/commits/9f3e28853defa9275ce724275e9472a468e58bb1
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'pkgs.buildEnv' fails with 'paths' derivations containing an empty file:

    pkgs.buildEnv {
      name = "touch";

      paths = [
        (pkgs.stdenvNoCC.mkDerivation {
          installPhase = ''touch "$out"'';
          name = "touch";
          src = ./.;
        })
      ];
    }

For convenience, 'paths' derivations containing an empty file should be
ignored, avoiding workarounds like replacing 'touch $out' with 'mkdir
$out'.

This change makes the following command work:

    nix \
      build \
      --expr "
        let
          pkgs = import <nixpkgs> {};
        in
          pkgs.buildEnv {
            name = ''touch'';

            paths = [
              (pkgs.stdenvNoCC.mkDerivation {
                installPhase = ''touch \$out'';
                name = ''touch'';
                src = ./.;
              })
            ];
          }
      " \
      --impure
---
 pkgs/build-support/buildenv/builder.pl | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
index 975e76df05c0..1312ce806895 100755
--- a/pkgs/build-support/buildenv/builder.pl
+++ b/pkgs/build-support/buildenv/builder.pl
@@ -117,9 +117,16 @@ sub prependDangling {
 sub findFiles {
     my ($relName, $target, $baseName, $ignoreCollisions, $checkCollisionContents, $priority) = @_;
 
-    # The store path must not be a file
-    if (-f $target && isStorePath $target) {
-        die "The store path $target is a file and can't be merged into an environment using pkgs.buildEnv!";
+    if (-f $target) {
+        if (-z $target) {
+            warn "skipping empty file: `$target'\n";
+            return;
+        }
+
+        # The store path must not be a file
+        if (isStorePath $target) {
+            die "The store path $target is a file and can't be merged into an environment using pkgs.buildEnv!";
+        }
     }
 
     # Urgh, hacky...
