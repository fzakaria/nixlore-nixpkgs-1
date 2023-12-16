From: "Andrew Scott" <3648487+ayyess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Support spaces in substitute wrapper replacements
Date: Sat, 16 Dec 2023 12:46:14 +0000
Message-ID: <274719.patch.29e0435e79cf@nixpkgs.nixlore.dev>
In-Reply-To: <274719@nixpkgs.nixlore.dev>
References: <274719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274719/commits/29e0435e79cfb851eb85f5e1a8ec5246f7e1cb62
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this change, spaces would result in "Invalid command line
argument" errors for the subsequent words due to substituteStream
expecting flags such as "--replace". This change aligns the behaviour
between the substitute wrapper and substituteInPlace command in stdenv.

Fixes #178438
---
 pkgs/build-support/substitute/substitute.nix |  1 +
 pkgs/build-support/substitute/substitute.sh  | 11 ++++++-----
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/substitute/substitute.nix b/pkgs/build-support/substitute/substitute.nix
index 7f0332334585..52c0a705e68e 100644
--- a/pkgs/build-support/substitute/substitute.nix
+++ b/pkgs/build-support/substitute/substitute.nix
@@ -11,4 +11,5 @@ stdenvNoCC.mkDerivation ({
   inherit (args) src;
   preferLocalBuild = true;
   allowSubstitutes = false;
+  __structuredAttrs = true;
 } // args // { replacements = args.replacements; })
diff --git a/pkgs/build-support/substitute/substitute.sh b/pkgs/build-support/substitute/substitute.sh
index dbac275a80ed..43ad15732900 100644
--- a/pkgs/build-support/substitute/substitute.sh
+++ b/pkgs/build-support/substitute/substitute.sh
@@ -1,17 +1,18 @@
+source $NIX_ATTRS_SH_FILE
 source $stdenv/setup
 
 args=
 
-target=$out
+target="$out"
 if test -n "$dir"; then
-    target=$out/$dir/$name
-    mkdir -p $out/$dir
+    target="$out/$dir/$name"
+    mkdir -p "$out/$dir"
 fi
 
-substitute $src $target $replacements
+substitute "$src" "$target" "${replacements[@]}"
 
 if test -n "$isExecutable"; then
-    chmod +x $target
+    chmod +x "$target"
 fi
 
 eval "$postInstall"
