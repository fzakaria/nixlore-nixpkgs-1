From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] mlton: Fix invalid string escape
Date: Sat, 14 Dec 2024 13:24:40 +0000
Message-ID: <365186.patch.ac27331127ab@nixpkgs.nixlore.dev>
In-Reply-To: <365186@nixpkgs.nixlore.dev>
References: <365186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365186/commits/ac27331127ab250e61442aae10db18aad642bd38
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mlton/20210117-binary.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/mlton/20210117-binary.nix b/pkgs/development/compilers/mlton/20210117-binary.nix
index 523d46ed8c39..f95c6e330b6f 100644
--- a/pkgs/development/compilers/mlton/20210117-binary.nix
+++ b/pkgs/development/compilers/mlton/20210117-binary.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     (fetchpatch {
       name = "remove-duplicate-if.patch";
       url = "https://github.com/MLton/mlton/commit/22002cd0a53a1ab84491d74cb8dc6a4e50c1f7b7.patch";
-      decode = "sed -e 's|Makefile\.binary|Makefile|g'";
+      decode = "sed -e 's|Makefile\\.binary|Makefile|g'";
       hash = "sha256-Gtmc+OIh+m7ordSn74fpOKVDQDtYyLHe6Le2snNCBYQ=";
     })
   ];
