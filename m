From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] emacs: remove unused parameters to make nixf-tidy-review bot happy
Date: Sun, 28 Jul 2024 06:33:26 +0000
Message-ID: <330589.patch.5805cf21a8b2@nixpkgs.nixlore.dev>
In-Reply-To: <330589@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589/commits/5805cf21a8b24491b5d50bb4afb6740bbfe129a8
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/build-support/elpa.nix    | 2 --
 pkgs/applications/editors/emacs/build-support/generic.nix | 4 +---
 pkgs/applications/editors/emacs/build-support/trivial.nix | 6 +-----
 3 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/elpa.nix b/pkgs/applications/editors/emacs/build-support/elpa.nix
index 3e40cd6df56b..48381c4239eb 100644
--- a/pkgs/applications/editors/emacs/build-support/elpa.nix
+++ b/pkgs/applications/editors/emacs/build-support/elpa.nix
@@ -11,8 +11,6 @@ in
 libBuildHelper.extendMkDerivation' genericBuild (finalAttrs:
 
 { pname
-, version
-, src
 , dontUnpack ? true
 , meta ? {}
 , ...
diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
index a3943dda188c..3ff10ee865fb 100644
--- a/pkgs/applications/editors/emacs/build-support/generic.nix
+++ b/pkgs/applications/editors/emacs/build-support/generic.nix
@@ -25,9 +25,7 @@ in
 
 libBuildHelper.extendMkDerivation' stdenv.mkDerivation (finalAttrs:
 
-{ pname
-, version
-, buildInputs ? []
+{ buildInputs ? []
 , nativeBuildInputs ? []
 , packageRequires ? []
 , propagatedBuildInputs ? []
diff --git a/pkgs/applications/editors/emacs/build-support/trivial.nix b/pkgs/applications/editors/emacs/build-support/trivial.nix
index fa3cd2fe5633..2c20b0567c68 100644
--- a/pkgs/applications/editors/emacs/build-support/trivial.nix
+++ b/pkgs/applications/editors/emacs/build-support/trivial.nix
@@ -8,11 +8,7 @@ in
 
 libBuildHelper.extendMkDerivation' (callPackage ./generic.nix envargs) (finalAttrs:
 
-{ pname
-, version
-, src
-, ...
-}@args:
+args:
 
 {
   buildPhase = args.buildPhase or ''
