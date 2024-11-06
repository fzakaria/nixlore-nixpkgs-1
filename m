From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.htseq: 2.0.4 -> 2.0.9
Date: Wed, 06 Nov 2024 15:55:58 +0000
Message-ID: <354042.patch.053fbe5f03de@nixpkgs.nixlore.dev>
In-Reply-To: <354042@nixpkgs.nixlore.dev>
References: <354042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354042/commits/053fbe5f03de69c2d163b390c3ea8870b6080a81
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/htseq/htseq/compare/release_2.0.4...release_2.0.9
---
 pkgs/development/python-modules/htseq/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/htseq/default.nix b/pkgs/development/python-modules/htseq/default.nix
index f5327c0edb40..fc965bbae573 100644
--- a/pkgs/development/python-modules/htseq/default.nix
+++ b/pkgs/development/python-modules/htseq/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   swig,
   cython,
   matplotlib,
@@ -15,25 +14,16 @@
 }:
 buildPythonPackage rec {
   pname = "htseq";
-  version = "2.0.4";
+  version = "2.0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "htseq";
     repo = "htseq";
     rev = "release_${version}";
-    hash = "sha256-7ocrmuj9LOtPz9XbI5rKGcdE5JbFz/pZh00Nie65XxE=";
+    hash = "sha256-i83BY7/p98/pfYzebolNW/6yNwtb2R5ARCSG3rAq2/M=";
   };
 
-  patches = [
-    # https://github.com/htseq/htseq/pull/84
-    (fetchpatch {
-      name = "replace-distutils-with-sysconfig.patch";
-      url = "https://github.com/htseq/htseq/commit/f0f1e464ee9aee56f0b44f905e7b3355b0bb8f29.patch";
-      hash = "sha256-yDYkXCPy+YFgnk1rnXwCB998aZwVd5nJeejZIgeEzAo=";
-    })
-  ];
-
   nativeBuildInputs = [ swig ];
 
   build-system = [
