From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] crystalline: 0.15.0 -> 0.17.1
Date: Mon, 21 Apr 2025 16:44:33 +0000
Message-ID: <400558.patch.3a7541cf1eae@nixpkgs.nixlore.dev>
In-Reply-To: <400558@nixpkgs.nixlore.dev>
References: <400558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400558/commits/3a7541cf1eaee3453bc5bbaa88e8d4a87e02adcd
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elbywan/crystalline/compare/v0.15.0...v0.17.1
---
 .../tools/language-servers/crystalline/default.nix          | 6 ++++--
 .../tools/language-servers/crystalline/shards.nix           | 5 -----
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/language-servers/crystalline/default.nix b/pkgs/development/tools/language-servers/crystalline/default.nix
index 314520bea4cf..da09b48bf735 100644
--- a/pkgs/development/tools/language-servers/crystalline/default.nix
+++ b/pkgs/development/tools/language-servers/crystalline/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   llvmPackages,
   openssl,
+  shards,
   makeWrapper,
   _experimental-update-script-combinators,
   crystal2nix,
@@ -13,7 +14,7 @@
 }:
 
 let
-  version = "0.15.0";
+  version = "0.17.1";
 in
 crystal.buildCrystalPackage rec {
   pname = "crystalline";
@@ -23,7 +24,7 @@ crystal.buildCrystalPackage rec {
     owner = "elbywan";
     repo = "crystalline";
     rev = "v${version}";
-    hash = "sha256-6ZAogEuOJH1QQ6NSJ+8KZUSFSgQAcvd4U9vWNAGix/M=";
+    hash = "sha256-SIfInDY6KhEwEPZckgobOrpKXBDDd0KhQt/IjdGBhWo=";
   };
 
   format = "crystal";
@@ -33,6 +34,7 @@ crystal.buildCrystalPackage rec {
     llvmPackages.llvm
     openssl
     makeWrapper
+    shards
   ];
 
   doCheck = false;
diff --git a/pkgs/development/tools/language-servers/crystalline/shards.nix b/pkgs/development/tools/language-servers/crystalline/shards.nix
index 2e53527fd0b8..562ce6870101 100644
--- a/pkgs/development/tools/language-servers/crystalline/shards.nix
+++ b/pkgs/development/tools/language-servers/crystalline/shards.nix
@@ -19,9 +19,4 @@
     rev = "e448ce83486f99ef016c311e10ec0cac805cded3";
     sha256 = "13yp7805xpd605jpfpb3srqb0psy25w7n6x9mpkcyvzhqmpnpfyq";
   };
-  version_from_shard = {
-    url = "https://github.com/hugopl/version_from_shard.git";
-    rev = "v1.2.5";
-    sha256 = "0xizj0q4rd541rwjbx04cjifc2gfx4l5v6q2y7gmd0ndjmkgb8ik";
-  };
 }
