From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cage: 0.1.5-unstable-2024-07-29 -> 0.2.0
Date: Mon, 07 Oct 2024 04:12:36 +0000
Message-ID: <347010.patch.9ddfebc8a0fe@nixpkgs.nixlore.dev>
In-Reply-To: <347010@nixpkgs.nixlore.dev>
References: <347010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347010/commits/9ddfebc8a0fe0d7a85e49ee65f34add0404606e7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cage-kiosk/cage/compare/d3fb99d6654325ec46277cfdb589f89316bed701...v0.2.0
---
 .../window-managers/cage/default.nix          | 16 +++----------
 .../cage/inject-git-commit.patch              | 23 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 4 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/cage/inject-git-commit.patch

diff --git a/pkgs/applications/window-managers/cage/default.nix b/pkgs/applications/window-managers/cage/default.nix
index 9d22cefc461b..ab9f8c5e2340 100644
--- a/pkgs/applications/window-managers/cage/default.nix
+++ b/pkgs/applications/window-managers/cage/default.nix
@@ -1,5 +1,4 @@
 { lib, stdenv, fetchFromGitHub
-, substituteAll
 , meson, ninja, pkg-config, wayland-scanner, scdoc, makeWrapper
 , wlroots, wayland, wayland-protocols, pixman, libxkbcommon, xcbutilwm
 , systemd, libGL, libX11, mesa
@@ -9,24 +8,15 @@
 
 stdenv.mkDerivation rec {
   pname = "cage";
-  version = "0.1.5-unstable-2024-07-29";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "cage-kiosk";
     repo = "cage";
-    rev = "d3fb99d6654325ec46277cfdb589f89316bed701";
-    hash = "sha256-WP0rWO9Wbs/09wTY8IlIUybnVUnwiNdXD9JgsoVG4rM=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-2SFtz62z0EF8cpFTC6wGi125MD4a5mkXqP/C+7fH+3g=";
   };
 
-  patches = [
-    # TODO: Remove on next stable release.
-    (substituteAll {
-      src = ./inject-git-commit.patch;
-      gitCommit = lib.substring 0 7 src.rev;
-      gitBranch = "master";
-    })
-  ];
-
   depsBuildBuild = [
     pkg-config
   ];
diff --git a/pkgs/applications/window-managers/cage/inject-git-commit.patch b/pkgs/applications/window-managers/cage/inject-git-commit.patch
deleted file mode 100644
index b1c73f4a0761..000000000000
--- a/pkgs/applications/window-managers/cage/inject-git-commit.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/meson.build b/meson.build
-index 4c0cbe280f..d4479741c8 100644
---- a/meson.build
-+++ b/meson.build
-@@ -68,14 +68,12 @@
- 
- version = '@0@'.format(meson.project_version())
- git = find_program('git', native: true, required: false)
--if git.found()
--  git_commit = run_command([git, 'rev-parse', '--short', 'HEAD'], check: false)
--  git_branch = run_command([git, 'rev-parse', '--abbrev-ref', 'HEAD'], check: false)
--  if git_commit.returncode() == 0 and git_branch.returncode() == 0
-+if true
-+  if true
-     version = '@0@-@1@ (branch \'@2@\')'.format(
-       meson.project_version(),
--      git_commit.stdout().strip(),
--      git_branch.stdout().strip(),
-+      '@gitCommit@'.strip(),
-+      '@gitBranch@'.strip(),
-     )
-   endif
- endif
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8cd809caae6..d8c95fb6558f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28526,7 +28526,7 @@ with pkgs;
   cardo = callPackage ../data/fonts/cardo { };
 
   cage = callPackage ../applications/window-managers/cage {
-    wlroots = wlroots_0_17;
+    wlroots = wlroots_0_18;
   };
 
   calf = callPackage ../applications/audio/calf {
