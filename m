From: "Peter Membrey" <peter@membrey.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] Add dependency 'ar' and fix path
Date: Wed, 21 May 2025 16:47:06 +0000
Message-ID: <409481.patch.996d332cb759@nixpkgs.nixlore.dev>
In-Reply-To: <409481@nixpkgs.nixlore.dev>
References: <409481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409481/commits/996d332cb7590d9f52825b3be4c29564b8ca9f4f
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f5c286263efb6cccf73e1ecffee960db5aaa69c)
---
 pkgs/by-name/de/debsigs/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/de/debsigs/package.nix b/pkgs/by-name/de/debsigs/package.nix
index ce9cba98f6d0..ec3bc52be75d 100644
--- a/pkgs/by-name/de/debsigs/package.nix
+++ b/pkgs/by-name/de/debsigs/package.nix
@@ -1,4 +1,5 @@
 {
+  binutils,
   lib,
   perlPackages,
   fetchFromGitLab,
@@ -17,6 +18,11 @@ perlPackages.buildPerlPackage rec {
 
   sourceRoot = "${src.name}/perl";
 
+  postPatch = ''
+    substituteInPlace arf.pm \
+      --replace-fail /usr/bin/ar ${binutils.bintools}/bin/ar
+  '';
+
   meta = {
     description = "Manipulate the cryptographic signatures stored inside a .deb file";
     mainProgram = "debsigs";
