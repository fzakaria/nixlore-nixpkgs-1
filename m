From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bfg-repo-cleaner: add passthru.tests.version
Date: Wed, 20 Nov 2024 07:56:07 +0000
Message-ID: <357491.patch.5a4df0c14f94@nixpkgs.nixlore.dev>
In-Reply-To: <357491@nixpkgs.nixlore.dev>
References: <357491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357491/commits/5a4df0c14f9445c297fbb52db6cb065e25469ff9
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bf/bfg-repo-cleaner/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bf/bfg-repo-cleaner/package.nix b/pkgs/by-name/bf/bfg-repo-cleaner/package.nix
index 2199c15bf498..c62b18021b8a 100644
--- a/pkgs/by-name/bf/bfg-repo-cleaner/package.nix
+++ b/pkgs/by-name/bf/bfg-repo-cleaner/package.nix
@@ -4,6 +4,8 @@
   fetchurl,
   jre,
   makeWrapper,
+  testers,
+  bfg-repo-cleaner,
 }:
 
 stdenv.mkDerivation rec {
@@ -29,6 +31,10 @@ stdenv.mkDerivation rec {
     makeWrapper "${jre}/bin/java" $out/bin/bfg --add-flags "-cp $out/share/java/$jarName com.madgag.git.bfg.cli.Main"
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = bfg-repo-cleaner;
+  };
+
   meta = with lib; {
     homepage = "https://rtyley.github.io/bfg-repo-cleaner/";
     # Descriptions taken with minor modification from the homepage of bfg-repo-cleaner
