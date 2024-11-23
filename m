From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] scx.cscheds: let it fetch it's own libbpf
Date: Sat, 23 Nov 2024 07:54:39 +0000
Message-ID: <358340.patch.c0b5e2d91864@nixpkgs.nixlore.dev>
In-Reply-To: <358340@nixpkgs.nixlore.dev>
References: <358340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358340/commits/c0b5e2d9186447765a526c2950fd51c30e4f8f82
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d285c731edc0a72abb16cb06c0f8c13234342499)
---
 pkgs/os-specific/linux/scx/scx_cscheds.nix | 34 ++++++++++++----------
 pkgs/os-specific/linux/scx/update.sh       |  2 +-
 pkgs/os-specific/linux/scx/version.json    |  4 +--
 3 files changed, 21 insertions(+), 19 deletions(-)

diff --git a/pkgs/os-specific/linux/scx/scx_cscheds.nix b/pkgs/os-specific/linux/scx/scx_cscheds.nix
index 336b314ed38e..b26829e3db7f 100644
--- a/pkgs/os-specific/linux/scx/scx_cscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_cscheds.nix
@@ -11,13 +11,13 @@
   bpftools,
   elfutils,
   zlib,
-  libbpf,
+  zstd,
 }:
 
 let
   versionInfo = lib.importJSON ./version.json;
 
-  # scx needs a specific commit of bpftool
+  # scx needs a specific commit of bpftool and libbpf
   # can be found in meson.build of scx src
   # grep 'bpftool_commit =' ./meson.build
   bpftools_src = fetchFromGitHub {
@@ -26,6 +26,13 @@ let
     inherit (versionInfo.bpftool) rev hash;
     fetchSubmodules = true;
   };
+  # grep 'libbpf_commit = ' ./meson.build
+  libbpf_src = fetchFromGitHub {
+    owner = "libbpf";
+    repo = "libbpf";
+    inherit (versionInfo.libbpf) rev hash;
+    fetchSubmodules = true;
+  };
 
   # scx needs a specific commit of bpftool
   # this imitates the fetch_bpftool script in src/meson-scripts
@@ -34,6 +41,12 @@ let
     cd "$1"
     cp --no-preserve=mode,owner -r "${bpftools_src}/" ./bpftool
   '';
+  fetchLibbpf = writeShellScript "fetch_libbpf" ''
+    [ "$2" == '${libbpf_src.rev}' ] || exit 1
+    cd "$1"
+    cp --no-preserve=mode,owner -r "${libbpf_src}/" ./libbpf
+    mkdir -p ./libbpf/src/usr/include
+  '';
 
   # Fixes a bug with the meson build script where it specifies
   # /bin/bash twice in the script
@@ -42,24 +55,15 @@ let
     exec ${lib.getExe bash} "$@"
   '';
 
-  # Won't build with stable libbpf, so use the latest commit
-  libbpf-git = libbpf.overrideAttrs (oldAttrs: {
-    src = fetchFromGitHub {
-      owner = "libbpf";
-      repo = "libbpf";
-      inherit (versionInfo.libbpf) rev hash;
-      fetchSubmodules = true;
-    };
-  });
-
 in
 mkScxScheduler "c" {
   schedulerName = "scx_cscheds";
 
   postPatch = ''
-    rm meson-scripts/fetch_bpftool
+    rm meson-scripts/fetch_bpftool meson-scripts/fetch_libbpf
     patchShebangs ./meson-scripts
     cp ${fetchBpftool} meson-scripts/fetch_bpftool
+    cp ${fetchLibbpf} meson-scripts/fetch_libbpf
     substituteInPlace meson.build \
       --replace-fail '[build_bpftool' "['${misbehaviorBash}', build_bpftool"
   '';
@@ -73,7 +77,7 @@ mkScxScheduler "c" {
   buildInputs = [
     elfutils
     zlib
-    libbpf-git
+    zstd
   ];
 
   mesonFlags = [
@@ -82,8 +86,6 @@ mkScxScheduler "c" {
       # upstream systemd files are a hassle to patch
       "systemd" = false;
       "openrc" = false;
-      # libbpf is already fetched as FOD
-      "libbpf_a" = false;
       # not for nix
       "libalpm" = false;
     })
diff --git a/pkgs/os-specific/linux/scx/update.sh b/pkgs/os-specific/linux/scx/update.sh
index 4e8048d803e2..891c577491d0 100755
--- a/pkgs/os-specific/linux/scx/update.sh
+++ b/pkgs/os-specific/linux/scx/update.sh
@@ -26,7 +26,7 @@ pushd "$tmp/scx"
 bpftoolRev=$(grep 'bpftool_commit =' ./meson.build | awk -F"'" '{print $2}')
 bpftoolHash=$(nix-prefetch-git https://github.com/libbpf/bpftool.git --rev $bpftoolRev --fetch-submodules --quiet | jq -r .hash)
 
-libbpfRev=$(curl -s "https://api.github.com/repos/libbpf/libbpf/commits/master" | jq -r '.sha')
+libbpfRev=$(grep 'libbpf_commit =' ./meson.build | awk -F"'" '{print $2}')
 libbpfHash=$(nix-prefetch-git https://github.com/libbpf/libbpf.git --rev $libbpfRev --fetch-submodules --quiet | jq -r .hash)
 
 jq \
diff --git a/pkgs/os-specific/linux/scx/version.json b/pkgs/os-specific/linux/scx/version.json
index 99148b7e3c73..1ec33382867b 100644
--- a/pkgs/os-specific/linux/scx/version.json
+++ b/pkgs/os-specific/linux/scx/version.json
@@ -8,7 +8,7 @@
     "hash": "sha256-pItTVewlXgB97AC/WH9rW9J/eYSe2ZdBkJaAgGnDeUU="
   },
   "libbpf": {
-    "rev": "09b9e83102eb8ab9e540d36b4559c55f3bcdb95d",
-    "hash": "sha256-0PadA9OppNGmgSTLi8sXrh3syxPVkqrnTkBr8cyp+Ug="
+    "rev": "686f600bca59e107af4040d0838ca2b02c14ff50",
+    "hash": "sha256-uIu57gFkPhBCq3RqKb6J4r5OB4X5/V9q8HqIafUc+Do="
   }
 }
