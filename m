From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] stdenv/freebsd: isolate bootstrap process more
Date: Fri, 14 Mar 2025 05:24:07 +0000
Message-ID: <389733.patch.594993063bf2@nixpkgs.nixlore.dev>
In-Reply-To: <389733@nixpkgs.nixlore.dev>
References: <389733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389733/commits/594993063bf2aeb6eafda267b3aa734a9c8f244e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying instead of symlinking prevents leakage of the bootstrap FHS
into the 0->1 bootstrap stage. The symptom this addresses is libssh2
failing because it can't find libssl, since it is failing to use the
ld wrapper.
---
 pkgs/stdenv/freebsd/default.nix      | 3 +++
 pkgs/stdenv/freebsd/linkBootstrap.sh | 6 +++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 20fabb8a6bda..a2e6b834aade 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -62,6 +62,9 @@ let
         name = attrs.name or (builtins.baseNameOf (builtins.elemAt attrs.paths 0));
         src = bootstrapArchive;
         builder = "${bootstrapArchive}/bin/bash";
+        # this script will prefer to link files instead of copying them.
+        # this prevents clang in particular, but possibly others, from calling readlink(argv[0])
+        # and obtaining dependencies, ld(1) in particular, from there instead of $PATH.
         args = [ ./linkBootstrap.sh ];
         PATH = "${bootstrapArchive}/bin";
         paths = attrs.paths;
diff --git a/pkgs/stdenv/freebsd/linkBootstrap.sh b/pkgs/stdenv/freebsd/linkBootstrap.sh
index 19b491d2c3c4..73f984d1f1f0 100644
--- a/pkgs/stdenv/freebsd/linkBootstrap.sh
+++ b/pkgs/stdenv/freebsd/linkBootstrap.sh
@@ -6,5 +6,9 @@ for path in $paths; do
         exit 1
     fi
     mkdir -p $out/$(dirname $path)
-    ln -s $src/$path $out/$path
+    if [[ -d $src/$path ]]; then
+        ln -s $src/$path $out/$path
+    else
+        cp -RL $src/$path $out/$path
+    fi
 done
