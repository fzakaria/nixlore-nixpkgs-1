From: "Kirens" <dev@erik.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_26: Fix doc and man outputs
Date: Sun, 23 Mar 2025 23:04:09 +0000
Message-ID: <392549.patch.d78b3d97d653@nixpkgs.nixlore.dev>
In-Reply-To: <392549@nixpkgs.nixlore.dev>
References: <392549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392549/commits/d78b3d97d653bb94c0d655e4cce1efef480bbece
X-GitHub-Login: Kirens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When $doc and $man are directories ln silently creates links within them
instead. By specifying `ln -T` our intent is communicated, and the build
fails unless we also remove their mistaken mkdir
---
 .../nix/vendor/2_26/packaging/everything.nix                | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/vendor/2_26/packaging/everything.nix b/pkgs/tools/package-management/nix/vendor/2_26/packaging/everything.nix
index aab58cc82509..1835eefb643b 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/vendor/2_26/packaging/everything.nix
@@ -154,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
       devPaths = lib.mapAttrsToList (_k: lib.getDev) finalAttrs.finalPackage.libs;
     in
     ''
-      mkdir -p $out $dev/nix-support $doc $man
+      mkdir -p $out $dev/nix-support
 
       # Custom files
       echo $libs >> $dev/nix-support/propagated-build-inputs
@@ -168,8 +168,8 @@ stdenv.mkDerivation (finalAttrs: {
       done
 
       # Forwarded outputs
-      ln -s ${nix-manual} $doc
-      ln -s ${nix-manual.man} $man
+      ln -sT ${nix-manual} $doc
+      ln -sT ${nix-manual.man} $man
     '';
 
   passthru = {
