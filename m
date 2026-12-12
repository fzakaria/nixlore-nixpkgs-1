From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] guile_2_2: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:05:18 +0000
Message-ID: <601296.patch.347b9de7e3c6@nixpkgs.nixlore.dev>
In-Reply-To: <601296@nixpkgs.nixlore.dev>
References: <601296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601296/commits/347b9de7e3c619ce8d43bfe5aa1e57d9bb3158a7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/guile/2.2.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/guile/2.2.nix b/pkgs/development/interpreters/guile/2.2.nix
index 140ea705f865..9318cefa87eb 100644
--- a/pkgs/development/interpreters/guile/2.2.nix
+++ b/pkgs/development/interpreters/guile/2.2.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchpatch,
+  bashNonInteractive,
   boehmgc,
   buildPackages,
   coverageAnalysis ? null,
@@ -38,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     buildPackages.stdenv.cc
   ]
   ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) pkgsBuildBuild.guile_2_2;
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     makeWrapper
     pkg-config
@@ -47,7 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
     libtool
     libunistring
     readline
-  ];
+  ]
+  # Shebangs of guild, guile-config and guile-snarf
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
   propagatedBuildInputs = [
     boehmgc
     gmp
