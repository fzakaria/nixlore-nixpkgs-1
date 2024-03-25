From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] haskell: makePackageSet: Run phases manually with genericBuild
Date: Mon, 25 Mar 2024 23:26:32 +0000
Message-ID: <299045.patch.b191a299f630@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/b191a299f630e7cb14cc6677a0d9e79ba3b698d0
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use canonical tools from setup.sh. Don't assume if a phase is a Bash
function or a Bash variable.
---
 pkgs/development/haskell-modules/make-package-set.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 52d0af869cec..21b0bf0260b5 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -576,9 +576,8 @@ in package-set { inherit pkgs lib callPackage; } self // {
           ];
           dontUnpack = false;
         } ''
-        unpackPhase
-        cd "''${sourceRoot:-.}"
-        patchPhase
+        # Unpack and patch
+        phases="''${prePhases[*]-} unpackPhase patchPhase" genericBuild
         mkdir out
         HOME=$PWD cabal sdist --output-directory out
         mv out/*.tar.gz $out
