From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] guile_1_8: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:05:16 +0000
Message-ID: <601296.patch.f6eb9d51d98b@nixpkgs.nixlore.dev>
In-Reply-To: <601296@nixpkgs.nixlore.dev>
References: <601296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601296/commits/f6eb9d51d98b6d987384e7550799ff89d94f81a0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/guile/1.8.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/guile/1.8.nix b/pkgs/development/interpreters/guile/1.8.nix
index 939c17af21ad..51c9185ac56f 100644
--- a/pkgs/development/interpreters/guile/1.8.nix
+++ b/pkgs/development/interpreters/guile/1.8.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   buildPackages,
+  bashNonInteractive,
   gawk,
   gmp,
   libtool,
@@ -41,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     buildPackages.stdenv.cc
   ]
   ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) pkgsBuildBuild.guile_1_8;
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     makeWrapper
     pkg-config
@@ -48,7 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libtool
     readline
-  ];
+  ]
+  # Shebangs of guile-snarf, guile-tools and share/guile/1.8/scripts
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
   propagatedBuildInputs = [
     gmp
 
