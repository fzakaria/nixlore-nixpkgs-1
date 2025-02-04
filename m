From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bash: Deprecate unnecessary withDocs flag
Date: Tue, 04 Feb 2025 16:02:19 +0000
Message-ID: <379368.patch.10053c5dfd67@nixpkgs.nixlore.dev>
In-Reply-To: <379368@nixpkgs.nixlore.dev>
References: <379368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379368/commits/10053c5dfd67af52347bee51643d8664e28a8f0a
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bash is distributing the rendered docs with the source,
so no build tools are used or needed anymore.

This was not the case originally, see dd91141a06860bea45b0e4a4a33f4c3980965325
---
 pkgs/shells/bash/5.nix          | 7 ++++---
 pkgs/top-level/all-packages.nix | 2 --
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 9ca6e396e676..ac172d6da111 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -9,8 +9,7 @@
   # patch for cygwin requires readline support
 , interactive ? stdenv.hostPlatform.isCygwin
 , readline
-, withDocs ? false
-, texinfo
+, withDocs ? null
 , forFHSEnv ? false
 
 , pkgsStatic
@@ -22,6 +21,9 @@ let
     inherit sha256;
   });
 in
+lib.warnIf (withDocs != null) ''
+  bash: `.override { withDocs = true; }` is deprecated, the docs are always included.
+''
 stdenv.mkDerivation rec {
   pname = "bash${lib.optionalString interactive "-interactive"}";
   version = "5.2${patch_suffix}";
@@ -101,7 +103,6 @@ stdenv.mkDerivation rec {
   # Note: Bison is needed because the patches above modify parse.y.
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook bison ]
-    ++ lib.optional withDocs texinfo
     ++ lib.optional stdenv.hostPlatform.isDarwin stdenv.cc.bintools;
 
   buildInputs = lib.optional interactive readline;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30f86fc3ec11..4a201065591c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5592,11 +5592,9 @@ with pkgs;
   # WARNING: this attribute is used by nix-shell so it shouldn't be removed/renamed
   bashInteractive = callPackage ../shells/bash/5.nix {
     interactive = true;
-    withDocs = true;
   };
   bashInteractiveFHS = callPackage ../shells/bash/5.nix {
     interactive = true;
-    withDocs = true;
     forFHSEnv = true;
   };
 
