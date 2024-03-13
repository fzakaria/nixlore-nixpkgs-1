From: "Siddhartha" <dev@sdht.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xvfb-run: new update url
Date: Wed, 13 Mar 2024 03:16:37 +0000
Message-ID: <295512.patch.461eb1fac2d5@nixpkgs.nixlore.dev>
In-Reply-To: <295512@nixpkgs.nixlore.dev>
References: <295512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295512/commits/461eb1fac2d5c8d0622fe6db72a235fc6073151e
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/xvfb-run/default.nix | 19 ++++++++++---------
 pkgs/tools/misc/xvfb-run/update.sh   |  8 ++++----
 2 files changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
index eb1e7c5b01b7..41bc30074698 100644
--- a/pkgs/tools/misc/xvfb-run/default.nix
+++ b/pkgs/tools/misc/xvfb-run/default.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenvNoCC
-, fetchFromGitHub
+, fetchFromGitLab
 , makeWrapper
 , xorgserver
 , getopt
@@ -13,15 +13,16 @@
 , installShellFiles
 , xterm
 }:
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "xvfb-run";
-  version = "1+g87f6705";
+  version = "1+g842f671";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitLab {
+    domain = "gitlab.archlinux.org";
     owner = "archlinux";
-    repo = "svntogit-packages";
-    rev = "87f67054c49b32511893acd22be94c47ecd44b4a";
-    sha256 = "sha256-KEg92RYgJd7naHFDKbdXEy075bt6NLcmX8VhQROHVPs=";
+    repo = "packaging/packages/xorg-server";
+    rev = "842f671c8b950e599a327e9abd4f01f65301203f";
+    sha256 = "sha256-2wy95ngMxNiZVMko0SVYi2bNR8y50hmFHyS+gpt4sd0=";
   };
 
   nativeBuildInputs = [ makeWrapper installShellFiles ];
@@ -32,8 +33,8 @@ stdenvNoCC.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp $src/trunk/xvfb-run $out/bin/xvfb-run
-    installManPage $src/trunk/xvfb-run.1
+    cp $src/xvfb-run $out/bin/xvfb-run
+    installManPage $src/xvfb-run.1
 
     chmod a+x $out/bin/xvfb-run
     patchShebangs $out/bin/xvfb-run
diff --git a/pkgs/tools/misc/xvfb-run/update.sh b/pkgs/tools/misc/xvfb-run/update.sh
index e592323154e2..845c4d188dca 100755
--- a/pkgs/tools/misc/xvfb-run/update.sh
+++ b/pkgs/tools/misc/xvfb-run/update.sh
@@ -1,17 +1,17 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused nix-prefetch jq common-updater-scripts
+#!nix-shell -i bash -p jq common-updater-scripts nix-prefetch-git
 # shellcheck shell=bash
 
 set -e
 
-info=$(nix-prefetch-git --quiet --url "https://github.com/archlinux/svntogit-packages" --rev "refs/heads/packages/xorg-server")
+info=$(nix-prefetch-git --quiet --url "https://gitlab.archlinux.org/archlinux/packaging/packages/xorg-server.git" --rev "refs/heads/main")
 
 rev=$(jq -r '.rev' <<< "$info")
 sha256=$(nix hash to-sri --type sha256 "$(jq -r '.sha256' <<< "$info")")
 dir=$(jq -r '.path' <<< "$info")
 
-newXvfbsha=$(sha256sum "$dir/trunk/xvfb-run")
-oldXvfbsha=$(sha256sum "$(nix build --quiet ".#xvfb-run.src" --json --no-link | jq -r '.[].outputs.out')/trunk/xvfb-run")
+newXvfbsha=$(sha256sum "$dir/xvfb-run")
+oldXvfbsha=$(sha256sum "$(nix build --quiet ".#xvfb-run.src" --json --no-link | jq -r '.[].outputs.out')/xvfb-run")
 
 if [[ "$newXvfbsha" != "$oldXvfbsha" ]]; then
     (
