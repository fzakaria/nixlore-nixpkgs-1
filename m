From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vkd3d-proton: huge refactor
Date: Fri, 14 Jun 2024 18:42:49 +0000
Message-ID: <319877.patch.29e4c7edfa79@nixpkgs.nixlore.dev>
In-Reply-To: <319877@nixpkgs.nixlore.dev>
References: <319877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319877/commits/29e4c7edfa79bc3ab0459e32df019204755ed8cf
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- detach sources acquisition to `sources.nix`

  Because it is a bit complex:
  - fetchSubmodules
    - maybe they should be manually fetched?
  - the build scripts call Git commands

  Also, pass them as input and as passthru.

- split outputs
- strictDeps
- no nested with
- change maintainer to AndersonTorres
---
 pkgs/by-name/vk/vkd3d-proton/package.nix | 67 +++++++++++++-----------
 pkgs/by-name/vk/vkd3d-proton/sources.nix | 40 ++++++++++++++
 2 files changed, 76 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/vk/vkd3d-proton/sources.nix

diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
index 7616db1e021e..aa3513c58958 100644
--- a/pkgs/by-name/vk/vkd3d-proton/package.nix
+++ b/pkgs/by-name/vk/vkd3d-proton/package.nix
@@ -1,41 +1,46 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, wine, glslang }:
+{
+  lib,
+  callPackage,
+  glslang,
+  meson,
+  ninja,
+  stdenv,
+  wine,
+  # Configurable options
+  sources ? callPackage ./sources.nix { },
+}:
 
-let
-  # these are both embedded in the output files
-  rev = "83308675078e9ea263fa8c37af95afdd15b3ab71";
-  # git describe --tags
-  shortRev = builtins.substring 0 8 rev;
-  realVersion = "v2.8-302-g${shortRev}";
-in
+stdenv.mkDerivation (finalAttrs: {
+  inherit (sources.vkd3d-proton) pname version src;
 
-stdenv.mkDerivation rec {
-  pname = "vkd3d-proton";
-  version = "unstable-2023-04-21";
+  outputs = [ "out" "dev" ];
 
-  nativeBuildInputs = [ meson ninja wine glslang ];
+  nativeBuildInputs = [
+    glslang
+    meson
+    ninja
+    wine
+  ];
 
-  src = fetchFromGitHub {
-    owner = "HansKristian-Work";
-    repo = pname;
-    inherit rev;
-    sha256 = "sha256-iLpVvYmWhqy0rbbyJoT+kxzIqp68Vsb/TkihGtQQucU=";
-    fetchSubmodules = true;
-  };
+  strictDeps = true;
 
-  prePatch = ''
+  postPatch = ''
     substituteInPlace meson.build \
-      --replace "vkd3d_build = vcs_tag(" \
-                "vkd3d_build = vcs_tag( fallback : '${shortRev}'", \
-      --replace "vkd3d_version = vcs_tag(" \
-                "vkd3d_version = vcs_tag( fallback : '${realVersion}'",
+      --replace-fail "vkd3d_build = vcs_tag(" \
+                     "vkd3d_build = vcs_tag( fallback : '$(cat .nixpkgs-auxfiles/vkd3d_build)'", \
+      --replace-fail "vkd3d_version = vcs_tag(" \
+                     "vkd3d_version = vcs_tag( fallback : '$(cat .nixpkgs-auxfiles/vkd3d_version)'",
   '';
 
-  meta = with lib; {
+  passthru = {
+    inherit sources;
+  };
+
+  meta = {
     homepage = "https://github.com/HansKristian-Work/vkd3d-proton";
-    description =
-      "A fork of VKD3D, which aims to implement the full Direct3D 12 API on top of Vulkan";
-    license = licenses.lgpl21;
-    maintainers = with maintainers; [ expipiplus1 ];
-    platforms = platforms.all;
+    description = "A fork of VKD3D, which aims to implement the full Direct3D 12 API on top of Vulkan";
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    inherit (wine.meta) platforms;
   };
-}
+})
diff --git a/pkgs/by-name/vk/vkd3d-proton/sources.nix b/pkgs/by-name/vk/vkd3d-proton/sources.nix
new file mode 100644
index 000000000000..91a56dcb1335
--- /dev/null
+++ b/pkgs/by-name/vk/vkd3d-proton/sources.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+}:
+
+{
+  vkd3d-proton = let
+    self = {
+      pname = "vkd3d-proton";
+      version = "2.8-unstable-2023-04-21";
+
+      src = fetchFromGitHub {
+        owner = "HansKristian-Work";
+        repo = "vkd3d-proton";
+        rev = "83308675078e9ea263fa8c37af95afdd15b3ab71";
+        fetchSubmodules = true;
+        #
+        # Some files are filled by using Git commands; it requires deepClone.
+        # More info at `checkout_ref` function in nix-prefetch-git.
+        # However, `.git` is a bit nondeterministic (and Git itself makes no
+        # guarrantees whatsoever).
+        # Then, in order to enhance reproducibility, what we will do here is:
+        #
+        # - Execute the desired Git commands;
+        # - Save the obtained info into files;
+        # - Remove `.git` afterwards.
+        #
+        deepClone = true;
+        postFetch = ''
+          cd $out
+          mkdir -p .nixpkgs-auxfiles/
+          git describe --always --exclude='*' --abbrev=15 --dirty=0 > .nixpkgs-auxfiles/vkd3d_build
+          git describe --always --tags --dirty=+ > .nixpkgs-auxfiles/vkd3d_version
+          find $out -name .git -print0 | xargs -0 rm -fr
+        '';
+        hash = "sha256-KAa7iidME3iVGLvGmCysU3Vnl14Et8Es/5n6m6E+jHU=";
+      };
+    };
+  in
+    self;
+}
