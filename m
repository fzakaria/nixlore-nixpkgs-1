From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peg: Fix cross
Date: Sun, 21 Jul 2024 05:21:40 +0000
Message-ID: <328824.patch.5cf822feb71d@nixpkgs.nixlore.dev>
In-Reply-To: <328824@nixpkgs.nixlore.dev>
References: <328824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328824/commits/5cf822feb71d787b6231a5259263eca5f7a21469
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I emailed the author to change it upstream since there's no
repository.
---
 pkgs/development/tools/parsing/peg/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/parsing/peg/default.nix b/pkgs/development/tools/parsing/peg/default.nix
index c5d6ad5b8703..988c3d461f85 100644
--- a/pkgs/development/tools/parsing/peg/default.nix
+++ b/pkgs/development/tools/parsing/peg/default.nix
@@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-uLcXvJOll2ijXWUlZ5pODOlOa/ZvkrrPKXnGR0VytFo=";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "strip" '$(STRIP)'
+  '';
+
   preBuild="makeFlagsArray+=( PREFIX=$out )";
 
   meta = with lib; {
