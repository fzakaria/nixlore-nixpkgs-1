From: "DeftDawg" <deftdawg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] - Fixes to update.sh - Fixes to derivation updateScript handling (thanks @numinit)
Date: Fri, 25 Apr 2025 02:57:16 +0000
Message-ID: <401615.patch.434d22ed5975@nixpkgs.nixlore.dev>
In-Reply-To: <401615@nixpkgs.nixlore.dev>
References: <401615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401615/commits/434d22ed597532adebd4d78bad5710833912eb34
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/darwin.nix  | 3 +++
 pkgs/by-name/lm/lmstudio/linux.nix   | 3 ++-
 pkgs/by-name/lm/lmstudio/package.nix | 4 ++--
 pkgs/by-name/lm/lmstudio/update.sh   | 6 ++++--
 4 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
index 9b2acdf5929a..f18a880feabe 100644
--- a/pkgs/by-name/lm/lmstudio/darwin.nix
+++ b/pkgs/by-name/lm/lmstudio/darwin.nix
@@ -7,6 +7,7 @@
   version,
   url,
   hash,
+  passthru,
 }:
 stdenv.mkDerivation {
   inherit meta pname version;
@@ -47,4 +48,6 @@ stdenv.mkDerivation {
     echo 'Copying extracted content into "sourceRoot"'
     cp -a $mnt/LM\ Studio.app $PWD/
   '';
+
+  inherit passthru;
 }
diff --git a/pkgs/by-name/lm/lmstudio/linux.nix b/pkgs/by-name/lm/lmstudio/linux.nix
index df9421c581c4..5b6e09171819 100644
--- a/pkgs/by-name/lm/lmstudio/linux.nix
+++ b/pkgs/by-name/lm/lmstudio/linux.nix
@@ -8,7 +8,7 @@
   meta,
   stdenv,
   lib,
-  patchelf,
+  passthru,
 }:
 let
   src = fetchurl { inherit url hash; };
@@ -21,6 +21,7 @@ appimageTools.wrapType2 {
     pname
     version
     src
+    passthru
     ;
 
   extraPkgs = pkgs: [ pkgs.ocl-icd ];
diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index edae449c943a..5da2f785865f 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -12,8 +12,6 @@ let
   version_x86_64-linux = "0.3.15-11";
   hash_x86_64-linux = "sha256-EfynIN6DGSvzOgI+E7CxycJ2KUlFZx2YRwRihjhE3SM=";
 
-  passthru.updateScript = ./update.sh;
-
   meta = {
     description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
     homepage = "https://lmstudio.ai/";
@@ -31,6 +29,7 @@ in
 if stdenv.hostPlatform.isDarwin then
   callPackage ./darwin.nix {
     inherit pname meta;
+    passthru.updateScript = ./update.sh;
     version = version_aarch64-darwin;
     url =
       args.url
@@ -40,6 +39,7 @@ if stdenv.hostPlatform.isDarwin then
 else
   callPackage ./linux.nix {
     inherit pname meta;
+    passthru.updateScript = ./update.sh;
     version = version_x86_64-linux;
     url =
       args.url
diff --git a/pkgs/by-name/lm/lmstudio/update.sh b/pkgs/by-name/lm/lmstudio/update.sh
index efbaf5a7d8d2..4b9f5ef47560 100755
--- a/pkgs/by-name/lm/lmstudio/update.sh
+++ b/pkgs/by-name/lm/lmstudio/update.sh
@@ -5,12 +5,14 @@ set -euo pipefail
 
 packages="$(curl -s -L "https://lmstudio.ai/" | grep -oE 'https://installers.lmstudio.ai[^"\]*' | sort -u | grep -v \\.exe)"
 for system in "aarch64-darwin darwin/arm64" "x86_64-linux linux/x64"; do
-  set -- ${system}
+  # shellcheck disable=SC2086
+  set -- ${system} # split string into variables $1 and $2
 
   arch="${1}"
   url=$(echo "${packages}" | grep "${2}")
   version="$(echo "${url}" | cut -d/ -f6)"
   hash=$(nix hash convert --hash-algo sha256 "$(nix-prefetch-url "${url}")")
 
-  update-source-version lmstudio "${version}" "${hash}" --system="${arch}" --version-key="version_${arch}"
+  update-source-version lmstudio "${version}" "${hash}" --system="${arch}" --version-key="version_${arch}" \
+    2> >(tee /dev/stderr) | grep -q "nothing to do" && exit
 done
