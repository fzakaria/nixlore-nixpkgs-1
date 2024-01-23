From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts/update: init
Date: Tue, 23 Jan 2024 14:19:06 +0000
Message-ID: <283229.patch.2233825b9da5@nixpkgs.nixlore.dev>
In-Reply-To: <283229@nixpkgs.nixlore.dev>
References: <283229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283229/commits/2233825b9da5de0c3231739ffe4648385c4ef543
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a normal script wrapper that's actually properly executable.
The old way of using `update.nix` still works, because it's essentially
unmodified.
---
 doc/stdenv/stdenv.chapter.md   | 4 ++--
 maintainers/scripts/update     | 3 +++
 maintainers/scripts/update.nix | 4 ++--
 3 files changed, 7 insertions(+), 4 deletions(-)
 create mode 100755 maintainers/scripts/update
 mode change 100755 => 100644 maintainers/scripts/update.nix

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index a5981d2efbe8..55f5845ba5ba 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -515,7 +515,7 @@ For simple packages, this is often enough, and will ensure that the package is u
 
 ##### How update scripts are executed? {#var-passthru-updateScript-execution}
 
-Update scripts are to be invoked by `maintainers/scripts/update.nix` script. You can run `nix-shell maintainers/scripts/update.nix` in the root of Nixpkgs repository for information on how to use it. `update.nix` offers several modes for selecting packages to update (e.g. select by attribute path, traverse Nixpkgs and filter by maintainer, etc.), and it will execute update scripts for all matched packages that have an `updateScript` attribute.
+Update scripts are to be invoked by the `maintainers/scripts/update` script. You can run `maintainers/scripts/update` for information on how to use it. It offers several modes for selecting packages to update (e.g. select by attribute path, traverse Nixpkgs and filter by maintainer, etc.), and it will execute update scripts for all matched packages that have an `updateScript` attribute.
 
 Each update script will be passed the following environment variables:
 
@@ -529,7 +529,7 @@ An update script will be usually run from the root of the Nixpkgs repository but
 :::
 
 ::: {.tip}
-While update scripts should not create commits themselves, `maintainers/scripts/update.nix` supports automatically creating commits when running it with `--argstr commit true`. If you need to customize commit message, you can have the update script implement [`commit`](#var-passthru-updateScript-commit) feature.
+While update scripts should not create commits themselves, `maintainers/scripts/update` supports automatically creating commits when running it with `--argstr commit true`. If you need to customize commit message, you can have the update script implement [`commit`](#var-passthru-updateScript-commit) feature.
 :::
 
 ##### Supported features {#var-passthru-updateScript-supported-features}
diff --git a/maintainers/scripts/update b/maintainers/scripts/update
new file mode 100755
index 000000000000..21f59c38fe93
--- /dev/null
+++ b/maintainers/scripts/update
@@ -0,0 +1,3 @@
+#!/usr/bin/env bash
+cd "$(dirname "${BASH_SOURCE[0]}")/../.."
+nix-shell maintainers/scripts/update.nix "$@"
diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
old mode 100755
new mode 100644
index 3aff32caf581..a3ff00663c3f
--- a/maintainers/scripts/update.nix
+++ b/maintainers/scripts/update.nix
@@ -1,7 +1,7 @@
 /*
-  To run:
+  Run with:
 
-      nix-shell maintainers/scripts/update.nix
+      maintainers/scripts/update
 
   See https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript
 */
