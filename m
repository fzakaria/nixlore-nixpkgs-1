From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] releaseTools: remove makeSourceTarball alias
Date: Tue, 08 Jul 2025 01:26:29 +0000
Message-ID: <423355.patch.136ec9668bf8@nixpkgs.nixlore.dev>
In-Reply-To: <423355@nixpkgs.nixlore.dev>
References: <423355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423355/commits/136ec9668bf888908a0d2654b61e02f6086f1496
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a compatibility alias added in 2009. I think it's time for
it to go.
---
 doc/release-notes/rl-2511.section.md   | 2 ++
 nixos/lib/make-channel.nix             | 4 ++--
 pkgs/build-support/release/default.nix | 3 +--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index d9bf6da4436f..cd92f2fbe72f 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -168,6 +168,8 @@
 
 - `debBuild`, `rpmBuild`, `mvnBuild` and `binaryTarball` in `releaseTools` have been removed.
 
+- The `releaseTools.makeSourceTarball` alias to `sourceTarball` has been removed.
+
 - `tooling-language-server` has been renamed to `deputy` (both the package and binary), following the rename of the upstream project.
 
 - `fetchFromBitBucket` has gained a `fetchgit` backend when passing in git-related arguments similar to `fetchFromGitHub`.
diff --git a/nixos/lib/make-channel.nix b/nixos/lib/make-channel.nix
index e366006e908c..46480dd884fa 100644
--- a/nixos/lib/make-channel.nix
+++ b/nixos/lib/make-channel.nix
@@ -10,12 +10,12 @@
   versionSuffix,
 }:
 
-pkgs.releaseTools.makeSourceTarball {
+pkgs.releaseTools.sourceTarball {
   name = "nixos-channel";
 
   src = nixpkgs;
 
-  officialRelease = false; # FIXME: fix this in makeSourceTarball
+  officialRelease = false; # FIXME: fix this in sourceTarball
   inherit version versionSuffix;
 
   buildInputs = [ pkgs.nix ];
diff --git a/pkgs/build-support/release/default.nix b/pkgs/build-support/release/default.nix
index d84bb57da0dc..8901bfc4b6e0 100644
--- a/pkgs/build-support/release/default.nix
+++ b/pkgs/build-support/release/default.nix
@@ -23,6 +23,7 @@ in
 rec {
   binaryTarball = throw "removed (8 Jul 2025)";
   debBuild = throw "removed (8 Jul 2025)";
+  makeSourceTarball = throw "removed (8 Jul 2025); use releaseTools.sourceTarball";
   mvnBuild = throw "removed (8 Jul 2025)";
   rpmBuild = throw "removed (8 Jul 2025)";
 
@@ -41,8 +42,6 @@ rec {
       // args
     );
 
-  makeSourceTarball = sourceTarball; # compatibility
-
   nixBuild =
     args:
     import ./nix-build.nix (
