From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/40] flutter: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 16:35:08 +0000
Message-ID: <370895.patch.4930316677b7@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895/commits/4930316677b7f341c745e411fec7b7c2d1e2534c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/engine/package.nix | 4 ++--
 pkgs/development/compilers/flutter/flutter.nix        | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
index 4693062cacb8..4c10c665b023 100644
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ b/pkgs/development/compilers/flutter/engine/package.nix
@@ -38,7 +38,7 @@
   ninja,
   python312,
   python39,
-  git,
+  gitMinimal,
   version,
   flutterVersion,
   dartSdkVersion,
@@ -176,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       python3
       (tools.vpython python3)
-      git
+      gitMinimal
       pkg-config
       ninja
       dart
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index dcd8073b4f39..8d0ba5b8fb8f 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -22,7 +22,7 @@
   callPackage,
   makeWrapper,
   darwin,
-  git,
+  gitMinimal,
   which,
   jq,
   flutterTools ? null,
@@ -64,7 +64,7 @@ let
     nativeBuildInputs = [
       makeWrapper
       jq
-      git
+      gitMinimal
     ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];
     strictDeps = true;
 
