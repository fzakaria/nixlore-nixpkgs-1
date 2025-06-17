From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-stdaux: 1.5.0 -> 1.6.0
Date: Tue, 17 Jun 2025 13:33:26 +0000
Message-ID: <417538.patch.8743803ffda6@nixpkgs.nixlore.dev>
In-Reply-To: <417538@nixpkgs.nixlore.dev>
References: <417538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417538/commits/8743803ffda60325a2d357cabd88a6383f784cd7
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/c-util/c-stdaux/compare/v1.5.0...v1.6.0
---
 pkgs/by-name/c-/c-stdaux/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/c-/c-stdaux/package.nix b/pkgs/by-name/c-/c-stdaux/package.nix
index d677c74f4038..520c744007dd 100644
--- a/pkgs/by-name/c-/c-stdaux/package.nix
+++ b/pkgs/by-name/c-/c-stdaux/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "c-stdaux";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "c-util";
     repo = "c-stdaux";
     tag = "v${version}";
-    hash = "sha256-MsnuEyVCmOIr/q6I1qyPsNXp48jxIEcXoYLHbOAZtW0=";
+    hash = "sha256-/15lop+WUkTW9v9h7BBdwRSpJgcBXaJNtMM7LXgcQE4=";
   };
 
   nativeBuildInputs = [
@@ -22,9 +22,7 @@ stdenv.mkDerivation rec {
     ninja
   ];
 
-  # Assertion failed: (false && "!__builtin_constant_p(c_align_to(16, non_constant_expr ? 8 : 16))"),
-  # function test_basic_gnuc, file ../src/test-basic.c, line 548.
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  doCheck = true;
 
   meta = {
     homepage = "https://github.com/c-util/c-stdaux";
