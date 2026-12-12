From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] guile_2_0: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:05:17 +0000
Message-ID: <601296.patch.f94698cb3bfc@nixpkgs.nixlore.dev>
In-Reply-To: <601296@nixpkgs.nixlore.dev>
References: <601296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601296/commits/f94698cb3bfc167de6ef1995845d9d45e89e4b80
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/guile/2.0.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/guile/2.0.nix b/pkgs/development/interpreters/guile/2.0.nix
index 0110357541fc..270b82cd2f3a 100644
--- a/pkgs/development/interpreters/guile/2.0.nix
+++ b/pkgs/development/interpreters/guile/2.0.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchpatch,
+  bashNonInteractive,
   boehmgc,
   buildPackages,
   gawk,
@@ -38,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) pkgsBuildBuild.guile_2_0;
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     makeWrapper
     pkg-config
@@ -47,7 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
     libtool
     libunistring
     libffi
-  ];
+  ]
+  # Shebangs of guild, guile-config and guile-snarf
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
   propagatedBuildInputs = [
     boehmgc
     gmp
