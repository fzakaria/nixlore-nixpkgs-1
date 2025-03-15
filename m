From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] build-support/go: replace `git` with `gitMinimal`
Date: Sat, 15 Mar 2025 20:57:45 +0000
Message-ID: <390220.patch.db40ae162ddd@nixpkgs.nixlore.dev>
In-Reply-To: <390220@nixpkgs.nixlore.dev>
References: <390220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390220/commits/db40ae162ddd6f8b5e0dd6d1f84c64ae9528a596
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 7e70597ea8f8..6130eddfd558 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -1,4 +1,4 @@
-{ go, cacert, git, lib, stdenv }:
+{ go, cacert, gitMinimal, lib, stdenv }:
 
 lib.extendMkDerivation {
   constructDrv = stdenv.mkDerivation;
@@ -66,7 +66,7 @@ lib.extendMkDerivation {
   (stdenv.mkDerivation {
     name = "${finalAttrs.name or "${finalAttrs.pname}-${finalAttrs.version}"}-go-modules";
 
-    nativeBuildInputs = (finalAttrs.nativeBuildInputs or [ ]) ++ [ go git cacert ];
+    nativeBuildInputs = (finalAttrs.nativeBuildInputs or [ ]) ++ [ go gitMinimal cacert ];
 
     inherit (finalAttrs) src modRoot;
 
