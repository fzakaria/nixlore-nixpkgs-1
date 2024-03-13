From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] yuzu, citra: use mirrors for src
Date: Wed, 13 Mar 2024 11:22:38 +0000
Message-ID: <295587.patch.b7555f6e5bd3@nixpkgs.nixlore.dev>
In-Reply-To: <295587@nixpkgs.nixlore.dev>
References: <295587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295587/commits/b7555f6e5bd311f2570e2ec5a47d48f4989a2b32
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solves the technical issue of upstream sources being unavailable. Which
doesn't block the build because the source is cached on cache.nixos.org but
breaks an aspect of reproducibility because others can no longer reproduce the
source without the binary cache.

As you can see, the hashes are all the same; no content has changed.

The implementation is quite complex because fetchgit isn't made to use mirrors
for submodules and submodules are also just kind of a pain to deal with in
general.

(The code could be deduplicated but it's expected to be obsolete in a few
month's time.)

yuzu-ea did not have to be touched; its source is still available.
---
 pkgs/applications/emulators/citra/default.nix | 66 +++++++++++++++++--
 pkgs/applications/emulators/yuzu/mainline.nix | 29 +++++++-
 2 files changed, 86 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/emulators/citra/default.nix b/pkgs/applications/emulators/citra/default.nix
index a4e4578632ae..6995e6b65edb 100644
--- a/pkgs/applications/emulators/citra/default.nix
+++ b/pkgs/applications/emulators/citra/default.nix
@@ -18,11 +18,37 @@ in {
     version = "2088";
 
     src = fetchFromGitHub {
-      owner = "citra-emu";
-      repo = "citra-nightly";
-      rev = "nightly-${version}";
+      owner = "PabloMK7";
+      repo = "citra";
+      rev = "480604ec72433f8cde3a8f6d22d3f8c86bea402f";
       sha256 = "0l9w4i0zbafcv2s6pd1zqb11vh0i7gzwbqnzlz9al6ihwbsgbj3k";
-      fetchSubmodules = true;
+      fetchSubmodules = false; # We do fetch these but must substitute mirror URLs beforehand
+      leaveDotGit = true;
+
+      # We must use mirrors because upstream yuzu got nuked.
+      # Sadly, the regular nix-prefetch-git doesn't support changing submodule urls.
+      # This substitutes mirrors and fetches the submodules manually.
+      postFetch = ''
+        pushd $out
+        # Git won't allow working on submodules otherwise...
+        git restore --staged .
+
+        cp .gitmodules{,.bak}
+
+        substituteInPlace .gitmodules \
+          --replace-fail yuzu-emu yuzu-emu-mirror \
+          --replace-fail citra-emu PabloMK7 \
+          --replace-fail merryhime yuzu-mirror \
+
+        git submodule update --init --recursive -j ''${NIX_BUILD_CORES:-1} --progress --depth 1 --checkout --force
+
+        mv .gitmodules{.bak,}
+
+        # Remove .git dirs
+        find . -name .git -type f -exec rm -rf {} +
+        rm -rf .git/
+        popd
+      '';
     };
 
     inherit branch compat-list;
@@ -33,11 +59,37 @@ in {
     version = "2766";
 
     src = fetchFromGitHub {
-      owner = "citra-emu";
-      repo = "citra-canary";
+      owner = "alessiot89";
+      repo = "citrus-canary";
       rev = "canary-${version}";
       sha256 = "1gm3ajphpzwhm3qnchsx77jyl51za8yw3r0j0h8idf9y1ilcjvi4";
-      fetchSubmodules = true;
+      fetchSubmodules = false; # We do fetch these but must substitute mirror URLs beforehand
+      leaveDotGit = true;
+
+      # We must use mirrors because upstream yuzu got nuked.
+      # Sadly, the regular nix-prefetch-git doesn't support changing submodule urls.
+      # This substitutes mirrors and fetches the submodules manually.
+      postFetch = ''
+        pushd $out
+        # Git won't allow working on submodules otherwise...
+        git restore --staged .
+
+        cp .gitmodules{,.bak}
+
+        substituteInPlace .gitmodules \
+          --replace-fail yuzu-emu yuzu-emu-mirror \
+          --replace-fail citra-emu PabloMK7 \
+          --replace-fail merryhime yuzu-mirror \
+
+        git submodule update --init --recursive -j ''${NIX_BUILD_CORES:-1} --progress --depth 1 --checkout --force
+
+        mv .gitmodules{.bak,}
+
+        # Remove .git dirs
+        find . -name .git -type f -exec rm -rf {} +
+        rm -rf .git/
+        popd
+      '';
     };
 
     inherit branch compat-list;
diff --git a/pkgs/applications/emulators/yuzu/mainline.nix b/pkgs/applications/emulators/yuzu/mainline.nix
index 2f735cac0782..67251d2fa73e 100644
--- a/pkgs/applications/emulators/yuzu/mainline.nix
+++ b/pkgs/applications/emulators/yuzu/mainline.nix
@@ -39,11 +39,36 @@ stdenv.mkDerivation(finalAttrs: {
   version = "1727";
 
   src = fetchFromGitHub {
-    owner = "yuzu-emu";
+    owner = "yuzu-emu-mirror";
     repo = "yuzu-mainline";
     rev = "mainline-0-${finalAttrs.version}";
     hash = "sha256-DKIVXy3OGUfdw/mZtPzom40KU51CvXaV+KqRjQseDyk=";
-    fetchSubmodules = true;
+    fetchSubmodules = false; # We do fetch these but must substitute mirror URLs beforehand
+    leaveDotGit = true;
+
+    # We must use mirrors because upstream yuzu got nuked.
+    # Sadly, the regular nix-prefetch-git doesn't support changing submodule urls.
+    # This substitutes mirrors and fetches the submodules manually.
+    postFetch = ''
+      pushd $out
+      # Git won't allow working on submodules otherwise...
+      git restore --staged .
+
+      cp .gitmodules{,.bak}
+
+      substituteInPlace .gitmodules \
+        --replace-fail yuzu-emu yuzu-emu-mirror \
+        --replace-fail merryhime yuzu-mirror \
+
+      git submodule update --init --recursive -j ''${NIX_BUILD_CORES:-1} --progress --depth 1 --checkout --force
+
+      mv .gitmodules{.bak,}
+
+      # Remove .git dirs
+      find . -name .git -type f -exec rm -rf {} +
+      rm -rf .git/
+      popd
+    '';
   };
 
   nativeBuildInputs = [
